//
//  MovieReviewRequest.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieReviewRequestModel {
    let movieId: Int
    let page: Int
    var language = "en"

    var query: [String: String] {
        [
            "page": String(page),
            "language": language
        ]
    }
}
