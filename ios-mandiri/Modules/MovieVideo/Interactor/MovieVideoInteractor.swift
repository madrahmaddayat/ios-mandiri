//
//  MovieVideoInteractor.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation
import RxSwift

protocol MovieVideoInteractorProtocol {
    func fetchTrailer(movieId: Int) -> Single<MovieVideoModel?>
}

final class MovieVideoInteractor: MovieVideoInteractorProtocol {
    private let apiClient: MovieVideoApiProtocol

    init(apiClient: MovieVideoApiProtocol) {
        self.apiClient = apiClient
    }

    func fetchTrailer(movieId: Int) -> Single<MovieVideoModel?> {
        let request = MovieVideoRequestModel(movieId: movieId)
        return apiClient.fetchVideos(request: request)
            .map { Self.makeTrailer(from: $0.results) }
    }

    private static func makeTrailer(from videos: [DataMovieVideoResponseModel]) -> MovieVideoModel? {
        let trailers = videos.filter { $0.site == "YouTube" && $0.type == "Trailer" }
        guard let trailer = trailers.last(where: { $0.official == true }) ?? trailers.last,
              let embedUrl = URL(string: "https://www.youtube.com/embed/\(trailer.key)?playsinline=1"),
              let youtubeUrl = URL(string: "https://www.youtube.com/watch?v=\(trailer.key)") else { return nil }
        return MovieVideoModel(title: trailer.name, embedUrl: embedUrl, youtubeUrl: youtubeUrl)
    }
}
