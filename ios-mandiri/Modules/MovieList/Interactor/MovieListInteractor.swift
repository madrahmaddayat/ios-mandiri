//
//  MovieListInteractor.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation
import RxSwift

protocol MovieListInteractorProtocol {
    func fetchMovies(genreId: Int, page: Int) -> Single<MovieListPageModel>
}

final class MovieListInteractor: MovieListInteractorProtocol {
    private let apiClient: MovieListApiProtocol
    private let maxPage = 500
    
    init(apiClient: MovieListApiProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchMovies(genreId: Int, page: Int) -> Single<MovieListPageModel> {
        apiClient.fetchMovies(request: MovieListRequestModel(genreId: genreId, page: page))
            .map { [maxPage] response in
                MovieListPageModel(movies: response.results.map(Self.makeMovie), hasNextPage: response.page < min(response.totalPages, maxPage))
                
            }
    }
    
    private static func makeMovie(from data: DataMovieListResponseModel) -> MovieListModel {
        let path = data.backdropPath ?? data.posterPath
        let rating = data.voteAverage ?? 0
        return MovieListModel(
            id: data.id,
            title: data.title,
            imageUrl: path.flatMap { URL(string: ListEndpoint.imageBaseUrl + $0)},
            rating: rating > 0 ? rating : nil
        )
    }
}
