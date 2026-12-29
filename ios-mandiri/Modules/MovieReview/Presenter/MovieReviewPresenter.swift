//
//  MovieReviewPresenter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

@MainActor
protocol MovieReviewViewProtocol: AnyObject {
    func render(_ state: MovieReviewState)
    func showNextPageLoading(_ isLoading: Bool)
    func showNextPageError(_ message: String)
}

@MainActor
protocol MovieReviewPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func willDisplayReview(at index: Int)
}

@MainActor
final class MovieReviewPresenter: MovieReviewPresenterProtocol {
    weak var view: MovieReviewViewProtocol?

    private let movieId: Int
    private let interactor: MovieReviewInteractorProtocol
    private let disposeBag = DisposeBag()
    private let prefetchDistance = 3

    private var reviews: [MovieReviewModel] = []
    private var currentPage = 0
    private var hasNextPage = true
    private var isLoading = false

    init(movieId: Int, interactor: MovieReviewInteractorProtocol) {
        self.movieId = movieId
        self.interactor = interactor
    }

    func viewDidLoad() { loadNextPage() }

    func didTapRetry() { loadNextPage() }

    func willDisplayReview(at index: Int) {
        guard index >= reviews.count - prefetchDistance else { return }
        loadNextPage()
    }

    private func loadNextPage() {
        guard !isLoading, hasNextPage else { return }
        isLoading = true
        showLoading()

        interactor.fetchReviews(movieId: movieId, page: currentPage + 1)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] page in
                self?.handleSuccess(page)
            }, onFailure: { [weak self] error in
                self?.handleFailure(error)
            })
            .disposed(by: disposeBag)
    }

    private func showLoading() {
        if reviews.isEmpty {
            view?.render(.loading)
        } else {
            view?.showNextPageLoading(true)
        }
    }

    private func handleSuccess(_ page: MovieReviewPage) {
        isLoading = false
        currentPage += 1
        hasNextPage = page.hasNextPage

        let existingIds = Set(reviews.map(\.id))
        reviews += page.reviews.filter { !existingIds.contains($0.id) }

        view?.showNextPageLoading(false)
        view?.render(reviews.isEmpty ? .empty : .loaded(reviews))
    }

    private func handleFailure(_ error: Error) {
        isLoading = false
        view?.showNextPageLoading(false)

        if reviews.isEmpty {
            view?.render(.error(error.displayMessage))
        } else {
            view?.showNextPageError(error.displayMessage)
        }
    }
}
