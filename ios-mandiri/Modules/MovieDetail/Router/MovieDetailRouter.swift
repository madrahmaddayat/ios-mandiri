//
//  MovieDetailRouter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

@MainActor
protocol MovieDetailRouterProtocol: AnyObject {
    func navigateToReview(movieId: Int)
    func navigateToVideo(movieId: Int)
}

@MainActor
final class MovieDetailRouter: MovieDetailRouterProtocol {
    weak var viewController: UIViewController?

    static func createModule(movieId: Int) -> UIViewController {
        let router = MovieDetailRouter()
        let presenter = MovieDetailPresenter(
            movieId: movieId,
            interactor: MovieDetailInteractor(apiClient: MovieDetailApi(client: ApiClient())),
            reviewInteractor: MovieReviewInteractor(apiClient: MovieReviewApi()),
            videoInteractor: MovieVideoInteractor(apiClient: MovieVideoApi()),
            router: router
        )
        let view = MovieDetailViewController(presenter: presenter)
        presenter.view = view
        router.viewController = view
        return view
    }

    func navigateToVideo(movieId: Int) {
        let video = MovieVideoRouter.createModule(movieId: movieId)
        viewController?.navigationController?.pushViewController(video, animated: true)
    }

    func navigateToReview(movieId: Int) {
        let review = MovieReviewRouter.createModule(movieId: movieId)
        viewController?.navigationController?.pushViewController(review, animated: true)
    }
}
