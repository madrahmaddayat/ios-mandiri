//
//  MovieReviewResponse.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieReviewResponseModel: Decodable {
    let page: Int
    let results: [DataMovieReviewResponseModel]
    let totalPages: Int
    let totalResults: Int
}

struct DataMovieReviewResponseModel: Decodable {
    let id: String
    let author: String
    let authorDetails: AuthorDetailsResponseModel?
    let content: String
    let createdAt: String?
}

struct AuthorDetailsResponseModel: Decodable {
    let rating: Double?
}
