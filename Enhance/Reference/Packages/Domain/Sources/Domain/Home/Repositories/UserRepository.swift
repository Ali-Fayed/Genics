//
//  UserRepository.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

public nonisolated protocol UserRepository: Sendable {
    func users(after cursor: Int?, limit: Int) async throws -> [UserProfile]
}
