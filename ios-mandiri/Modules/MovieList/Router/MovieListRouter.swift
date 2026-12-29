//
//  MovieListRouter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

@MainActor
protocol MovieListRouterProtocol: AnyObject {
    func navigateToMovieDetail(movie: MovieListModel)
}

@MainActor
final class MovieListRouter: MovieListRouterProtocol {
    weak var viewController: UIViewController?

    static func createModule(genre: GenreListModel) -> UIViewController {
        let router = MovieListRouter()
        let interactor = MovieListInteractor(apiClient: MovieListApi())
        let presenter = MovieListPresenter(genre: genre, interactor: interactor, router: router)
        let view = MovieListViewController(presenter: presenter)
        presenter.view = view
        router.viewController = view
        return view
    }

    func navigateToMovieDetail(movie: MovieListModel) {
        let detail = MovieDetailRouter.createModule(movieId: movie.id)
        viewController?.navigationController?.pushViewController(detail, animated: true)
    }
}
