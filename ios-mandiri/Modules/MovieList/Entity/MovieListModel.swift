//
//  MovieListModel.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation

struct MovieListModel: Equatable {
    let id: Int
    let title: String
    let imageUrl: URL?
    let rating: Double?
}
