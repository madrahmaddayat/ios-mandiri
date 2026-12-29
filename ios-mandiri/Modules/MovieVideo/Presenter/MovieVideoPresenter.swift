//
//  MovieVideoPresenter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

@MainActor
protocol MovieVideoViewProtocol: AnyObject {
    func render(_ state: MovieVideoState)
}

@MainActor
protocol MovieVideoPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func didTapOpenYoutube()
}

@MainActor
final class MovieVideoPresenter: MovieVideoPresenterProtocol {
    weak var view: MovieVideoViewProtocol?

    private let movieId: Int
    private let interactor: MovieVideoInteractorProtocol
    private let router: MovieVideoRouterProtocol
    private let disposeBag = DisposeBag()
    private var video: MovieVideoModel?
    private var isLoading = false

    init(movieId: Int, interactor: MovieVideoInteractorProtocol, router: MovieVideoRouterProtocol) {
        self.movieId = movieId
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() { loadTrailer() }

    func didTapRetry() { loadTrailer() }

    func didTapOpenYoutube() {
        guard let video else { return }
        router.openYoutube(url: video.youtubeUrl)
    }

    private func loadTrailer() {
        guard !isLoading else { return }
        isLoading = true
        view?.render(.loading)

        interactor.fetchTrailer(movieId: movieId)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] video in
                self?.handleSuccess(video)
            }, onFailure: { [weak self] error in
                self?.isLoading = false
                self?.view?.render(.error(error.displayMessage))
            })
            .disposed(by: disposeBag)
    }

    private func handleSuccess(_ video: MovieVideoModel?) {
        isLoading = false
        self.video = video
        view?.render(video.map { .loaded($0) } ?? .empty)
    }
}
