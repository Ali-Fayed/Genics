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
        requestData: URLRequestProviding,
        pagination isPaginating: Bool = false,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        do {
            let request = interceptor.adapt(try requestData.asURLRequest())
            execute(request: request, dataModel: dataModel, retryCount: 0, completion: completion)
        } catch {
            DispatchQueue.main.async {
                completion(.failure(error))
            }
        }
    }

    private func execute<T: Decodable>(
        request: URLRequest,
        dataModel: T.Type,
        retryCount: Int,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self else { return }
            self.logger.logRequestFinished(request)
            let httpResponse = response as? HTTPURLResponse
            self.logger.logResponse(httpResponse, for: request)

            if let error {
                DispatchQueue.main.async { completion(.failure(error)) }
                return
            }

            guard let httpResponse else {
                DispatchQueue.main.async { completion(.failure(NetworkError.invalidResponse)) }
                return
            }

            if self.interceptor.shouldRetry(
                request: request,
                statusCode: httpResponse.statusCode,
                retryCount: retryCount
            ) {
                let delay = self.interceptor.retryDelay
                DispatchQueue.global(qos: .userInitiated).asyncAfter(deadline: .now() + delay) { [weak self] in
                    self?.execute(request: request, dataModel: dataModel, retryCount: retryCount + 1, completion: completion)
                }
                return
            }

            guard (200...300).contains(httpResponse.statusCode), let data else {
                let statusError = NetworkError.http(status: httpResponse.statusCode, body: data ?? Data())
                DispatchQueue.main.async { completion(.failure(statusError)) }
                return
            }

            do {
                let decoded = try self.decoder.decode(T.self, from: data)
                DispatchQueue.main.async { completion(.success(decoded)) }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }.resume()
    }
}
