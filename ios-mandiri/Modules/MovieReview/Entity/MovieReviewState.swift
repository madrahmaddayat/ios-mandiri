//
//  MovieReviewState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

enum MovieReviewState: Equatable {
    case loading
    case loaded([MovieReviewModel])
    case empty
    case error(String)
}
