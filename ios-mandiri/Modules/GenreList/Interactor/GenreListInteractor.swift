//
//  GenreListInteractor.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import RxSwift

protocol GenreListInteractorProtocol {
    func fetchGenres() -> Single<[GenreListModel]>
}

final class GenreListInteractor: GenreListInteractorProtocol {
    private let apiClient: GenreListApiProtocol
    
    init(apiClient: GenreListApiProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchGenres() -> Single<[GenreListModel]> {
        apiClient.fetchGenres(request: GenreListRequestModel())
            .map {
                $0.genres.map {
                    GenreListModel(id: $0.id, name: $0.name)
                }
            }
    }
}
