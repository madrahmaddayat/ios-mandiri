//
//  MovieDetailPresenter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

@MainActor
protocol MovieDetailViewProtocol: AnyObject {
    func render(_ state: MovieDetailState)
    func renderReview(_ state: MovieDetailReviewState)
    func showTrailerButton()
}

@MainActor
protocol MovieDetailPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func didTapReview()
    func didTapTrailer()
}

@MainActor
final class MovieDetailPresenter: MovieDetailPresenterProtocol {
    weak var view: MovieDetailViewProtocol?

    private let movieId: Int
    private let interactor: MovieDetailInteractorProtocol
    private let reviewInteractor: MovieReviewInteractorProtocol
    private let videoInteractor: MovieVideoInteractorProtocol
    private let router: MovieDetailRouterProtocol
    private let disposeBag = DisposeBag()
    private var isLoading = false

    init(
        movieId: Int,
        interactor: MovieDetailInteractorProtocol,
        reviewInteractor: MovieReviewInteractorProtocol,
        videoInteractor: MovieVideoInteractorProtocol,
        router: MovieDetailRouterProtocol
    ) {
        self.movieId = movieId
        self.interactor = interactor
        self.reviewInteractor = reviewInteractor
        self.videoInteractor = videoInteractor
        self.router = router
    }

    func viewDidLoad() { loadMovieDetail() }

    func didTapRetry() { loadMovieDetail() }

    func didTapReview() { router.navigateToReview(movieId: movieId) }

    func didTapTrailer() { router.navigateToVideo(movieId: movieId) }

    private func loadMovieDetail() {
        guard !isLoading else { return }
        isLoading = true
        view?.render(.loading)

        interactor.fetchMovieDetail(movieId: movieId)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] movie in
                self?.isLoading = false
                self?.view?.render(.loaded(movie))
                self?.loadReview()
                self?.loadTrailer()
            }, onFailure: { [weak self] error in
                self?.isLoading = false
                self?.view?.render(.error(error.displayMessage))
            })
            .disposed(by: disposeBag)
    }

    private func loadTrailer() {
        videoInteractor.fetchTrailer(movieId: movieId)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] video in
                guard video != nil else { return }
                self?.view?.showTrailerButton()
            })
            .disposed(by: disposeBag)
    }

    private func loadReview() {
        reviewInteractor.fetchReviews(movieId: movieId, page: 1)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] page in
                self?.showReview(page)
            }, onFailure: { [weak self] _ in
                self?.view?.renderReview(.error)
            })
            .disposed(by: disposeBag)
    }

    private func showReview(_ page: MovieReviewPage) {
        guard let review = page.reviews.first else {
            view?.renderReview(.empty)
            return
        }
        view?.renderReview(.loaded(review: review, total: page.totalReviews))
    }
}
