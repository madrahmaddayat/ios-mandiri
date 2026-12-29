//
//  MovieVideoApi.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

protocol MovieVideoApiProtocol {
    func fetchVideos(request: MovieVideoRequestModel) -> Single<MovieVideoResponseModel>
}

final class MovieVideoApi: MovieVideoApiProtocol {
    private let client: ApiClientProtocol

    init(client: ApiClientProtocol = ApiClient()) {
        self.client = client
    }

    func fetchVideos(request: MovieVideoRequestModel) -> Single<MovieVideoResponseModel> {
        client.get(path: ListEndpoint.movieVideosPath(movieId: request.movieId), query: request.query)
    }
}
