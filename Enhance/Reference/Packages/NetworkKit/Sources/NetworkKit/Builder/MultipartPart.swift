//
//  MultipartPart.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// One field or file in a multipart body.
public struct MultipartPart: Sendable {
    /// The field's name.
    public let name: String
    /// The field's value or the file's bytes.
    public let data: Data
    /// Set for files.
    public let fileName: String?
    /// Such as image/png.
    public let contentType: String?

    /// Creates a field, or a file when it has a file name.
    public init(name: String, data: Data, fileName: String? = nil, contentType: String? = nil) {
        self.name = name
        self.data = data
        self.fileName = fileName
        self.contentType = contentType
    }

    /// The lines before the part's bytes. Names with quotes or line breaks could forge another part, so they are refused.
    func heading(boundary: String) throws -> Data {
        let metadata = [name, fileName, contentType].compactMap { $0 }
        guard !name.isEmpty, metadata.allSatisfy({ !$0.contains(where: \.isNewline) && !$0.contains("\"") })
        else { throw NetworkError.invalidRequest }
        var lines = "--\(boundary)\r\nContent-Disposition: form-data; name=\"\(name)\""
        if let fileName { lines += "; filename=\"\(fileName)\"" }
        if let contentType { lines += "\r\nContent-Type: \(contentType)" }
        return Data((lines + "\r\n\r\n").utf8)
    }
}
