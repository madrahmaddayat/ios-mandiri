//
//  GenreListState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

enum GenreListState: Equatable {
    case loading
    case loaded([GenreListModel])
    case empty
    case error(String)
}
