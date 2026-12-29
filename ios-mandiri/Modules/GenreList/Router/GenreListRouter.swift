//
//  GenreListRouter.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import UIKit

@MainActor
protocol GenreListRouterProtocol: AnyObject {
    func navigateToMovieList(genre: GenreListModel)
}

@MainActor
final class GenreListRouter: GenreListRouterProtocol {
    weak var viewController: UIViewController?

    static func createModule() -> UIViewController {
        let router = GenreListRouter()
        let interactor = GenreListInteractor(apiClient: GenreListApi())
        let presenter = GenreListPresenter(interactor: interactor, router: router)
        let view = GenreListViewController(presenter: presenter)
        presenter.view = view
        router.viewController = view
        return view
    }

    func navigateToMovieList(genre: GenreListModel) {
        let movieList = MovieListRouter.createModule(genre: genre)
        viewController?.navigationController?.pushViewController(movieList, animated: true)
    }
}
