//
//  UserResponse.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

nonisolated struct UserResponse: Identifiable, Decodable, Sendable {
    let id: Int
    let login: String
    let profile: URL?

    private enum CodingKeys: String, CodingKey {
        case id, login
        case profile = "html_url"
    }
}
