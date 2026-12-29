//
//  MovieDetailResponseModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieDetailResponseModel: Decodable {
    let id: Int
    let title: String
    let overview: String?
    let backdropPath: String?
    let posterPath: String?
    let releaseDate: String?
    let runtime: Int?
    let voteAverage: Double?
    let voteCount: Int?
    let genres: [DataGenreListResponseModel]?
}
