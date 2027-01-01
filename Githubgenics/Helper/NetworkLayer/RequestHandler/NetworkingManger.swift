//
//  NetworkingManger.swift
//  Githubgenics
//
//  Created by Ali Fayed on 18/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
import NetworkKit

final class NetworkingManger {
    static let shared = NetworkingManger()

    private let session: URLSession
    private let interceptor: RequestIntercptor
    private let logger: NetworkLogger
    private let decoder: JSONDecoder

    init(
        session: URLSession? = nil,
        interceptor: RequestIntercptor = RequestIntercptor(),
        logger: NetworkLogger = NetworkLogger()
    ) {
        if let session {
            self.session = session
        } else {
            let configuration = URLSessionConfiguration.default
            configuration.timeoutIntervalForRequest = 30
            configuration.timeoutIntervalForResource = 60
            self.session = URLSession(configuration: configuration)
        }
        self.interceptor = interceptor
        self.logger = logger
        self.decoder = JSONDecoder()
    }

    func performRequest<T: Decodable>(
        dataModel: T.Type,
        requestData: URLRequestProviding
    ) async throws -> T {
        let request = interceptor.adapt(try requestData.asURLRequest())
        return try await execute(request: request, dataModel: dataModel, retryCount: 0)
    }

    func performRequest<T: Decodable>(
        dataModel: T.Type,
        requestData: URLRequestProviding,
        pagination isPaginating: Bool = false,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        Task {
            do {
                let decoded = try await performRequest(dataModel: dataModel, requestData: requestData)
                await MainActor.run { completion(.success(decoded)) }
            } catch {
                await MainActor.run { completion(.failure(error)) }
            }
        }
    }

    private func execute<T: Decodable>(
        request: URLRequest,
        dataModel: T.Type,
        retryCount: Int
    ) async throws -> T {
        let (data, response) = try await session.data(for: request)
        logger.logRequestFinished(request)
        let httpResponse = response as? HTTPURLResponse
        logger.logResponse(httpResponse, for: request)

        guard let httpResponse else {
            throw NetworkError.invalidResponse
        }

        if interceptor.shouldRetry(
            request: request,
            statusCode: httpResponse.statusCode,
            retryCount: retryCount
        ) {
            try await Task.sleep(for: .seconds(interceptor.retryDelay))
            return try await execute(request: request, dataModel: dataModel, retryCount: retryCount + 1)
        }

        guard (200...300).contains(httpResponse.statusCode) else {
            throw NetworkError.http(status: httpResponse.statusCode, body: data)
        }

        return try decoder.decode(T.self, from: data)
    }
}
