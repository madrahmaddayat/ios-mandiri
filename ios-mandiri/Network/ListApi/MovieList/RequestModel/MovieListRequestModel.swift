//
//  MovieListRequestModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

struct MovieListRequestModel {
    let genreId: Int
    let page: Int
    var language = "en"
    
    var query: [String: String] {
        [
            "with_genres": String(genreId),
            "page": String(page),
            "language": language
        ]
    }
}
