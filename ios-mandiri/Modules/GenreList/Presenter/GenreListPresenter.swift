//
//  GenreListPresenter.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import RxSwift

@MainActor
protocol GenreListViewProtocol: AnyObject {
    func render(_ state: GenreListState)
}

@MainActor
protocol GenreListPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func didSelectGenre(at index: Int)
}

@MainActor
final class GenreListPresenter: GenreListPresenterProtocol {
    weak var view: GenreListViewProtocol?
    private let interactor: GenreListInteractorProtocol
    private let router: GenreListRouterProtocol
    private let disposeBag = DisposeBag()
    private var genres: [GenreListModel] = []

    init(interactor: GenreListInteractorProtocol, router: GenreListRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() { loadGenres() }
    func didTapRetry() { loadGenres() }

    func didSelectGenre(at index: Int) {
        guard genres.indices.contains(index) else { return }
        router.navigateToMovieList(genre: genres[index])
    }

    private func loadGenres() {
        view?.render(.loading)
        interactor.fetchGenres()
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] genres in
                self?.genres = genres
                self?.view?.render(genres.isEmpty ? .empty : .loaded(genres))
            }, onFailure: { [weak self] error in
                self?.view?.render(.error(Self.message(for: error)))
            })
            .disposed(by: disposeBag)
    }

    private static func message(for error: Error) -> String {
        switch error as? NetworkError {
        case .noConnection: return "Tidak ada koneksi internet."
        case .unauthorized: return "Akses ditolak. silahkan coba lagi dan periksa credential"
        case .server: return "Internal Server Error"
        default: return "Terjadi kesalahan. Silakan coba lagi."
        }
    }
}
