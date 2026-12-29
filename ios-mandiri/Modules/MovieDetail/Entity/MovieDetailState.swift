//
//  MovieDetailState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

enum MovieDetailState: Equatable {
    case loading
    case loaded(MovieDetailModel)
    case error(String)
}
