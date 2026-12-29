//
//  MovieReviewApi.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import RxSwift

protocol MovieReviewApiProtocol {
    func fetchReviews(request: MovieReviewRequestModel) -> Single<MovieReviewResponseModel>
}

final class MovieReviewApi: MovieReviewApiProtocol {
    private let client: ApiClientProtocol

    init(client: ApiClientProtocol = ApiClient()) {
        self.client = client
    }

    func fetchReviews(request: MovieReviewRequestModel) -> Single<MovieReviewResponseModel> {
        client.get(path: ListEndpoint.reviewListPath(movieId: request.movieId), query: request.query)
    }
}
