//
//  MovieVideoState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

enum MovieVideoState: Equatable {
    case loading
    case loaded(MovieVideoModel)
    case empty
    case error(String)
}
