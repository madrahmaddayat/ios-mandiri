//
//  MovieListState.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//


enum MovieListState: Equatable {
    case loading
    case loaded([MovieListModel])
    case empty
    case error(String)
}
