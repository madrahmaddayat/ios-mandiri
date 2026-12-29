//
//  ListEndpoint.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

enum ListEndpoint {
    static let baseUrl = "https://api.themoviedb.org/3"
    static let imageBaseUrl = "https://image.tmdb.org/t/p/w342"
    static let backdropBaseUrl = "https://image.tmdb.org/t/p/w780"
    static let genreListPath = "/genre/movie/list"
    static let movieListPath = "/discover/movie"
    
    static func movieDetailPath(movieId: Int) -> String {
        "/movie/\(movieId)"
    }
    
    static func reviewListPath(movieId: Int) -> String {
        "/movie/\(movieId)/reviews"
    }
    
    static func movieVideosPath(movieId: Int) -> String {
        "/movie/\(movieId)/videos"
    }
}

enum ListCredential {
    static let token = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkMTYwYmFjZDUzMTFjYzVjZWE4NTIzYzc3MGUzMzk0NCIsIm5iZiI6MTU5MzI1MjAyMy4xNjIsInN1YiI6IjVlZjcxOGI3YzcxNzZkMDAzOWE1ODBkNiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.COKIa2zFCCOo3a-hr2Qs6C7hQ7ja6VaBK3ux2LN2ZDE"
}
