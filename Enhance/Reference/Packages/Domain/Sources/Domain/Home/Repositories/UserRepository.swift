//
//  UserRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

public nonisolated protocol UserRepository: Sendable {
    func users(after cursor: Int?, limit: Int) async throws -> [UserProfile]
}
