//
//  MovieDetailReviewState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

enum MovieDetailReviewState: Equatable {
    case loaded(review: MovieReviewModel, total: Int)
    case empty
    case error
}
