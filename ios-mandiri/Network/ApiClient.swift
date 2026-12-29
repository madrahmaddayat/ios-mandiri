//
//  ApiClient.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import Foundation
import RxSwift

enum NetworkError: Error {
    case invalidUrl
    case noConnection
    case unauthorized
    case server(Int)
    case decoding
    case unknown
}

protocol ApiClientProtocol {
    func get<T: Decodable>(path: String, query: [String: String]) -> Single<T>
}


final class ApiClient: ApiClientProtocol {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func get<T: Decodable>(path: String, query: [String: String]) -> Single<T> {
        var components = URLComponents(string: ListEndpoint.baseUrl + path)
        if !query.isEmpty {
            components?.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        guard let url = components?.url else { return .error(NetworkError.invalidUrl) }

        var request = URLRequest(url: url, timeoutInterval: 30)
        request.setValue("Bearer \(ListCredential.token)", forHTTPHeaderField: "Authorization")

        return Single.create { [session] single in
            let task = session.dataTask(with: request) { data, response, error in
                single(Self.parse(data: data, response: response, error: error))
            }
            task.resume()
            return Disposables.create { task.cancel() }
        }
    }

    private static func parse<T: Decodable>(data: Data?, response: URLResponse?, error: Error?) -> Result<T, Error> {
        if let error {
            let isOffline = (error as? URLError)?.code == .notConnectedToInternet
            return .failure(isOffline ? NetworkError.noConnection : NetworkError.unknown)
        }
        guard let data, let status = (response as? HTTPURLResponse)?.statusCode else {
            return .failure(NetworkError.unknown)
        }
        switch status {
        case 200..<300:
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return Result { try decoder.decode(T.self, from: data) }
                .mapError { _ in NetworkError.decoding }
        case 401:
            return .failure(NetworkError.unauthorized)
        default:
            return .failure(NetworkError.server(status))
        }
    }
}
