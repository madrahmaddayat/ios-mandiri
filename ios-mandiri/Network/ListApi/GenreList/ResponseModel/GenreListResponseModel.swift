//
//  GenreListResponseModel.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

struct GenreListResponseModel: Decodable {
    let genres: [DataGenreListResponseModel]
}

struct DataGenreListResponseModel: Decodable {
    let id: Int
    let name: String
}
