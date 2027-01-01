//
//  UsersViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import AppResources
import Observation

@Observable
public final class UsersViewModel {
    private let repository: any UserRepository
    private let pageSize = 30
    private var failedRefresh = false
    public private(set) var users: [UserProfile] = []
    public private(set) var isLoading = false
    public private(set) var canLoadMore = true
    public private(set) var errorText: L10n?

    public init(repository: any UserRepository) {
        self.repository = repository
    }

    /// A failed refresh keeps the previous page visible until the replacement arrives.
    public func load(refresh: Bool = false) async {
        let replace = refresh || failedRefresh
        guard !isLoading, replace || canLoadMore else { return }
        isLoading = true
        errorText = nil
        defer { isLoading = false }
        do {
            let page = try await repository.users(after: replace ? nil : users.last?.id, limit: pageSize)
            try Task.checkCancellation()
            var seen = replace ? Set<Int>() : Set(users.map(\.id))
            let fresh = page.filter { seen.insert($0.id).inserted }
            users = replace ? fresh : users + fresh
            canLoadMore = page.count == pageSize && !fresh.isEmpty
            failedRefresh = false
        } catch is CancellationError {
            return
        } catch {
            guard !Task.isCancelled else { return }
            failedRefresh = replace
            errorText = error is UserListError ? .usersLimited : .usersError
        }
    }
}
