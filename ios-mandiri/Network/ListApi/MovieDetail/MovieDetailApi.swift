//
//  MovieDetailApi.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

protocol MovieDetailApiProtocol {
    func getDetailMovie(request: MovieDetailRequestModel) -> Single<MovieDetailResponseModel>
}

final class MovieDetailApi: MovieDetailApiProtocol {
    private let client: ApiClientProtocol
    
    init(client: ApiClientProtocol) {
        self.client = client
    }
    
    func getDetailMovie(request: MovieDetailRequestModel) -> Single<MovieDetailResponseModel> {
        client.get(path: ListEndpoint.movieDetailPath(movieId: request.movieId), query: request.query)
    }
}
