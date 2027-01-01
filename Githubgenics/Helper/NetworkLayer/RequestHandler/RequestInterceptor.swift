//
//  RequestInterceptor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 31/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation

final class RequestIntercptor: Sendable {
    let retryLimit = 5
    let retryDelay: TimeInterval = 10

    static func shouldAttachAuthorization(to url: URL?) -> Bool {
        guard
            let scheme = url?.scheme?.lowercased(),
            scheme == "https",
            let host = url?.host?.lowercased()
        else {
            return false
        }
        return host == "api.github.com"
    }

    static func isIdempotentMethod(_ method: String?) -> Bool {
        guard let method = method?.uppercased() else { return false }
        return method == "GET" || method == "HEAD" || method == "OPTIONS"
    }

    func adapt(_ urlRequest: URLRequest) -> URLRequest {
        var request = urlRequest
        if Self.shouldAttachAuthorization(to: request.url),
           let token = TokenManager.shared.fetchAccessToken() {
            request.setValue("token \(token)", forHTTPHeaderField: "Authorization")
        }
        return request
    }

    func shouldRetry(request: URLRequest, statusCode: Int, retryCount: Int) -> Bool {
        Self.isIdempotentMethod(request.httpMethod)
            && (500...599).contains(statusCode)
            && retryCount < retryLimit
    }
}
