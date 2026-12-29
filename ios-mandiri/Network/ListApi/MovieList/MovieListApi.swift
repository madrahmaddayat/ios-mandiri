//
//  MovieListApi.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

protocol MovieListApiProtocol {
    func fetchMovies(request: MovieListRequestModel) -> Single<MovieListResponseModel>
}

final class MovieListApi: MovieListApiProtocol {
    private let client : ApiClientProtocol
    
    init(client: ApiClientProtocol = ApiClient()) {
        self.client = client
    }
    
    func fetchMovies(request: MovieListRequestModel) -> Single<MovieListResponseModel> {
        client.get(path: ListEndpoint.movieListPath, query: request.query)
    }
}
