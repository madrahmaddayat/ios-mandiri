//
//  GenreListApi.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import RxSwift

protocol GenreListApiProtocol{
    func fetchGenres(request: GenreListRequestModel) -> Single<GenreListResponseModel>
}

final class GenreListApi: GenreListApiProtocol {
    private let client: ApiClientProtocol
    
    init(client: ApiClientProtocol = ApiClient()) {
        self.client = client
    }
    
    func fetchGenres(request: GenreListRequestModel) -> Single<GenreListResponseModel> {
        client.get(path: ListEndpoint.genreListPath, query: request.query)
    }
}
