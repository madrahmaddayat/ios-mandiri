//
//  MovieListResponseModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieListResponseModel: Decodable {
    let page: Int
    let results: [DataMovieListResponseModel]
    let totalPages: Int
}

struct DataMovieListResponseModel: Decodable {
    let id: Int
    let title: String
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double?
}
