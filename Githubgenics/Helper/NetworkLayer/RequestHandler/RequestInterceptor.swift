//
//  RequestInterceptor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 31/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Alamofire
import Foundation

final class RequestIntercptor: RequestInterceptor {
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

  func adapt(_ urlRequest: URLRequest, for session: Session, completion: @escaping (Result<URLRequest, Error>) -> Void) {
    var urlRequest = urlRequest
    if Self.shouldAttachAuthorization(to: urlRequest.url),
       let token = TokenManager.shared.fetchAccessToken() {
      urlRequest.setValue("token \(token)", forHTTPHeaderField: "Authorization")
    }
    completion(.success(urlRequest))
  }

  func retry(_ request: Request, for session: Session, dueTo error: Error, completion: @escaping (RetryResult) -> Void) {
    let response = request.task?.response as? HTTPURLResponse
    let method = request.request?.httpMethod
    // Retry safe idempotent requests for 5xx status codes only
    if
      Self.isIdempotentMethod(method),
      let statusCode = response?.statusCode,
      (500...599).contains(statusCode),
      request.retryCount < retryLimit {
        completion(.retryWithDelay(retryDelay))
    } else {
      return completion(.doNotRetry)
    }
  }
}
