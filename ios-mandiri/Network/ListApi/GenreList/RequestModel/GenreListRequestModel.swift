//
//  GenreListRequestModel.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

struct GenreListRequestModel {
    var language = "en"

    var query: [String: String] { ["language": language] }
}
