//
//  MovieReviewPage.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieReviewPage: Equatable {
    let reviews: [MovieReviewModel]
    let totalReviews: Int
    let hasNextPage: Bool
}
