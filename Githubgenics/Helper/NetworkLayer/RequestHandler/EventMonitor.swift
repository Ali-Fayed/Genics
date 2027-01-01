//
//  EventMonitor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 31/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation

final class NetworkLogger: Sendable {
    func logRequestFinished(_ request: URLRequest) {
        let method = request.httpMethod ?? "UNKNOWN"
        let host = request.url?.host ?? "unknown-host"
        let path = request.url?.path ?? ""
        AppLogger.network.debug("Request finished: \(method, privacy: .public) \(host, privacy: .public)\(path, privacy: .public)")
    }

    func logResponse(_ response: HTTPURLResponse?, for request: URLRequest) {
        let statusCode = response?.statusCode ?? -1
        let path = request.url?.path ?? ""
        AppLogger.network.debug("Response parsed: status \(statusCode, privacy: .public) for \(path, privacy: .public)")
    }
}
