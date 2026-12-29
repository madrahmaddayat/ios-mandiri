//
//  MovieReviewRouter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

@MainActor
enum MovieReviewRouter {
    static func createModule(movieId: Int) -> UIViewController {
        let interactor = MovieReviewInteractor(apiClient: MovieReviewApi())
        let presenter = MovieReviewPresenter(movieId: movieId, interactor: interactor)
        let view = MovieReviewViewController(presenter: presenter)
        presenter.view = view
        return view
    }
}
