//
//  MovieVideoRouter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

@MainActor
protocol MovieVideoRouterProtocol: AnyObject {
    func openYoutube(url: URL)
}

@MainActor
final class MovieVideoRouter: MovieVideoRouterProtocol {
    static func createModule(movieId: Int) -> UIViewController {
        let router = MovieVideoRouter()
        let interactor = MovieVideoInteractor(apiClient: MovieVideoApi())
        let presenter = MovieVideoPresenter(movieId: movieId, interactor: interactor, router: router)
        let view = MovieVideoViewController(presenter: presenter)
        presenter.view = view
        return view
    }

    func openYoutube(url: URL) {
        UIApplication.shared.open(url)
    }
}
