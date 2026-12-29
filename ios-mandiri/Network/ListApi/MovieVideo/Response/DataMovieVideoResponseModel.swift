//
//  DataMovieVideoResponseModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieVideoResponseModel: Decodable {
    let results: [DataMovieVideoResponseModel]
}

struct DataMovieVideoResponseModel: Decodable {
    let key: String
    let name: String
    let site: String
    let type: String
    let official: Bool?
}
