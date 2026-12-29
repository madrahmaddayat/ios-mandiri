//
//  MovieReviewInteractor.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation
import RxSwift

protocol MovieReviewInteractorProtocol {
    func fetchReviews(movieId: Int, page: Int) -> Single<MovieReviewPage>
}

final class MovieReviewInteractor: MovieReviewInteractorProtocol {
    private let apiClient: MovieReviewApiProtocol

    init(apiClient: MovieReviewApiProtocol) {
        self.apiClient = apiClient
    }

    func fetchReviews(movieId: Int, page: Int) -> Single<MovieReviewPage> {
        let request = MovieReviewRequestModel(movieId: movieId, page: page)
        return apiClient.fetchReviews(request: request)
            .map { response in
                MovieReviewPage(
                    reviews: response.results.map(Self.makeReview),
                    totalReviews: response.totalResults,
                    hasNextPage: response.page < response.totalPages
                )
            }
    }

    private static func makeReview(from data: DataMovieReviewResponseModel) -> MovieReviewModel {
        let date = data.createdAt.map { String($0.prefix(10)) }
        let content = data.content.trimmingCharacters(in: .whitespacesAndNewlines)
        return MovieReviewModel(
            id: data.id,
            author: DisplayFormatter.text(data.author),
            rating: DisplayFormatter.rating(data.authorDetails?.rating),
            date: DisplayFormatter.date(date),
            content: DisplayFormatter.text(content)
        )
    }
}
