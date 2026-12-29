//
//  MovieDetailModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation

struct MovieDetailModel: Equatable {
    let id: Int
    let title: String
    let overview: String
    let imageUrl: URL?
    let releaseDate: String
    let runtime: String
    let rating: String
    let genres: String
}
