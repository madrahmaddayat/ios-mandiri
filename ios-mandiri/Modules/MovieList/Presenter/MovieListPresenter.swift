//
//  MovieListPresenter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

@MainActor
protocol MovieListViewProtocol: AnyObject {
    func render(_ state: MovieListState)
    func showNextPageLoading(_ isLoading: Bool)
    func showNextPageError(_ message: String)
}

@MainActor
protocol MovieListPresenterProtocol: AnyObject {
    var title: String { get }
    func viewDidLoad()
    func didTapRetry()
    func willDisplayMovie(at index: Int)
    func didSelectMovie(at index: Int)
}

@MainActor
final class MovieListPresenter: MovieListPresenterProtocol {
    weak var view: MovieListViewProtocol?
    
    private let genre: GenreListModel
    private let interactor: MovieListInteractorProtocol
    private let router: MovieListRouterProtocol
    private let disposeBag = DisposeBag()
    private let preFetchDistance = 6
    
    private var movies: [MovieListModel] = []
    private var currentPage = 0
    private var hasNextPage: Bool = true
    private var isLoading: Bool = false
    
    var title: String {genre.name}
    init(genre: GenreListModel, interactor: MovieListInteractorProtocol, router: MovieListRouterProtocol) {
        self.genre = genre
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() { loadNextPage() }
    
    func didTapRetry() {
        currentPage = 0
        hasNextPage = true
        loadNextPage()
    }
    
    func willDisplayMovie(at index: Int) {
        guard index >= movies.count - preFetchDistance else { return }
        loadNextPage()
    }
    
    func didSelectMovie(at index: Int) {
        guard movies.indices.contains(index) else { return }
        router.navigateToMovieDetail(movie: movies[index])
    }
    
    private func loadNextPage() {
        guard !isLoading, hasNextPage else { return }
        isLoading = true
        showLoading()
        
        interactor.fetchMovies(genreId: genre.id, page: currentPage + 1)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] page in
                self?.handleSuccess(page)
            }, onFailure: { [weak self] error in
                self?.handleFailure(error)
            })
            .disposed(by: disposeBag)
    }
    
    private func showLoading() {
        if movies.isEmpty {
            view?.render(.loading)
        } else {
            view?.showNextPageLoading(true)
        }
    }
    
    private func handleSuccess(_ page: MovieListPageModel) {
        isLoading = false
        currentPage += 1
        hasNextPage = page.hasNextPage
        
        let existingIds = Set(movies.map(\.id))
        movies += page.movies.filter { !existingIds.contains($0.id) }
        
        view?.showNextPageLoading(false)
        view?.render(movies.isEmpty ? .empty : .loaded(movies))
    }
    
    private func handleFailure(_ error: Error) {
        isLoading = false
        view?.showNextPageLoading(false)
        
        if movies.isEmpty {
            view?.render(.error(error.displayMessage))
        } else {
            view?.showNextPageError(error.displayMessage)
        }
    }
}
