//
//  RequestBody.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

public extension RequestBuilder {
    /// Sends a value as JSON.
    func json<Value: Encodable>(_ value: Value, encoder: JSONEncoder = JSONEncoder()) throws -> Self {
        try body(encoder.encode(value), contentType: "application/json")
    }

    /// Sends plain text.
    func text(_ value: String) -> Self {
        body(Data(value.utf8), contentType: "text/plain; charset=utf-8")
    }

    /// Sends fields the way a web form does.
    func form(_ fields: [URLQueryItem]) -> Self {
        let encoded = Self.encode(fields).replacingOccurrences(of: "%20", with: "+")
        return body(Data(encoded.utf8), contentType: "application/x-www-form-urlencoded")
    }

    /// Sends small files with fields, built in memory. Use MultipartFile for large ones.
    func multipart(_ parts: [MultipartPart]) throws -> Self {
        guard !parts.isEmpty else { throw NetworkError.invalidRequest }
        let boundary = UUID().uuidString
        var data = Data()
        for part in parts {
            try data.append(part.heading(boundary: boundary))
            data.append(part.data)
            data.append(contentsOf: "\r\n".utf8)
        }
        data.append(contentsOf: "--\(boundary)--\r\n".utf8)
        return body(data, contentType: "multipart/form-data; boundary=\(boundary)")
    }

    /// Encode each name and value separately, including literal plus signs.
    internal static func encode(_ items: [URLQueryItem]) -> String {
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")
        return items.map { item in
            let name = item.name.addingPercentEncoding(withAllowedCharacters: allowed) ?? ""
            guard let value = item.value else { return name }
            return name + "=" + (value.addingPercentEncoding(withAllowedCharacters: allowed) ?? "")
        }.joined(separator: "&")
    }
}
