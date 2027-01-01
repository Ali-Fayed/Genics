//
//  MergingTransport.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Sends identical reads once. Screens that ask for the same thing at the same moment share one answer.
public actor MergingTransport: HTTPTransport {
    private typealias Answer = (Data, URLResponse)

    /// Requests that differ in any of these are never shared, including between two signed-in people.
    private struct Key: Hashable {
        let url: URL?
        let headers: [String: String]
        let cachePolicy: UInt
    }

    private struct Flight {
        let id: UUID
        let task: Task<Void, Never>
        var waiters: [UUID: CheckedContinuation<Answer, any Error>]
    }

    private let base: any HTTPTransport
    private var flights: [Key: Flight] = [:]

    /// Wraps the transport that does the sending.
    public init(_ base: any HTTPTransport) {
        self.base = base
    }

    /// Joins a matching request that is already on its way, or starts one.
    public func send(_ request: URLRequest) async throws -> (Data, URLResponse) {
        guard request.httpMethod == HTTPMethod.get.rawValue, request.httpBody == nil else { return try await base.send(request) }
        let key = Key(url: request.url, headers: request.allHTTPHeaderFields ?? [:], cachePolicy: request.cachePolicy.rawValue)
        let waiter = UUID()
        return try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { join(key, waiter: waiter, request: request, continuation: $0) }
        } onCancel: {
            Task { await self.leave(key, waiter: waiter) }
        }
    }

    private func join(_ key: Key, waiter: UUID, request: URLRequest, continuation: CheckedContinuation<Answer, any Error>) {
        guard !Task.isCancelled else { return continuation.resume(throwing: CancellationError()) }
        if flights[key] != nil {
            flights[key]?.waiters[waiter] = continuation
            return
        }
        let id = UUID()
        let task = Task { [base] in
            do {
                let answer = try await base.send(request)
                finish(key, id: id, with: .success(answer))
            } catch {
                finish(key, id: id, with: .failure(error))
            }
        }
        flights[key] = Flight(id: id, task: task, waiters: [waiter: continuation])
    }

    /// One screen leaving doesn't affect the others. The request stops when nobody waits for it.
    private func leave(_ key: Key, waiter: UUID) {
        guard let continuation = flights[key]?.waiters.removeValue(forKey: waiter) else { return }
        continuation.resume(throwing: CancellationError())
        guard flights[key]?.waiters.isEmpty == true else { return }
        flights.removeValue(forKey: key)?.task.cancel()
    }

    private func finish(_ key: Key, id: UUID, with result: Result<Answer, any Error>) {
        guard flights[key]?.id == id, let flight = flights.removeValue(forKey: key) else { return }
        for continuation in flight.waiters.values { continuation.resume(with: result) }
    }
}
