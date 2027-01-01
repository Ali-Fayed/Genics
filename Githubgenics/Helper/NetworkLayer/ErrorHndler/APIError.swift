//
//  APIError.swift
//  Githubgenics
//
//  Created by Ali Fayed on 16/10/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
struct ApiError: Error, Equatable, Codable {
    var message: String?
    var code: ErrorCode?
    var statusCode: Int?
    var details: [ErrorDetails]?
    init(_ code: ErrorCode?) {
        self.code = code
    }
    init(_ message: String, code: ErrorCode?) {
        self.message = message
        self.code = code
    }
    enum CodingKeys: String, CodingKey {
        case message
        case code
        case statusCode
        case details
    }
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        code = try values.decodeIfPresent(ErrorCode.self, forKey: .code)
        statusCode = try values.decodeIfPresent(Int.self, forKey: .statusCode)
        details = try values.decodeIfPresent([ErrorDetails].self, forKey: .details)
    }
}
struct ErrorDetails: Equatable, Codable {
    var name: String?
    var type: ErrorCode?
    var value: String?
    var message: String?
    var minCount: Int?
    var max: String?
    var min: String?
    enum CodingKeys: String, CodingKey {
        case name
        case type
        case value
        case message
        case minCount
        case max
        case min
    }
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        name = try values.decodeIfPresent(String.self, forKey: .name)
        type = try values.decodeIfPresent(ErrorCode.self, forKey: .type)
        value = try values.decodeIfPresent(String.self, forKey: .value)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        minCount = try values.decodeIfPresent(Int.self, forKey: .minCount)
        max = try values.decodeIfPresent(String.self, forKey: .max)
        min = try values.decodeIfPresent(String.self, forKey: .min)
    }
}
