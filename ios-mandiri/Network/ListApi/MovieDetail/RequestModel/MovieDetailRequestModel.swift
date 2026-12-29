//
//  MovieDetailRequestModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieDetailRequestModel {
    let movieId: Int
    var language = "en"
    
    var query: [String: String] { ["language":language] }
}
