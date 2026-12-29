//
//  MovieDetailInteractor.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation
import RxSwift

protocol MovieDetailInteractorProtocol {
    func fetchMovieDetail(movieId: Int) -> Single<MovieDetailModel>
}

final class MovieDetailInteractor: MovieDetailInteractorProtocol {
    private let apiClient: MovieDetailApiProtocol

    init(apiClient: MovieDetailApiProtocol) {
        self.apiClient = apiClient
    }

    func fetchMovieDetail(movieId: Int) -> Single<MovieDetailModel> {
        let request = MovieDetailRequestModel(movieId: movieId)
        return apiClient.getDetailMovie(request: request)
            .map(Self.makeMovieDetail)
    }

    private static func makeMovieDetail(from data: MovieDetailResponseModel) -> MovieDetailModel {
        let path = data.backdropPath ?? data.posterPath
        let genres = (data.genres ?? []).map(\.name).joined(separator: ", ")
        return MovieDetailModel(
            id: data.id,
            title: data.title,
            overview: DisplayFormatter.text(data.overview),
            imageUrl: path.flatMap { URL(string: ListEndpoint.backdropBaseUrl + $0) },
            releaseDate: DisplayFormatter.date(data.releaseDate),
            runtime: DisplayFormatter.runtime(data.runtime),
            rating: DisplayFormatter.rating(data.voteAverage),
            genres: DisplayFormatter.text(genres)
        )
    }
}
