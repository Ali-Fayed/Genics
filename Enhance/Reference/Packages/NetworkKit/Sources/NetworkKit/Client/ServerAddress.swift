//
//  ServerAddress.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// The server for this build. Debug and Release can each name their own host in Config.
public enum ServerAddress {
    /// Reads an address such as api.example.com/v1 from Info.plist. It leaves out https://, because // starts a comment in an xcconfig file.
    public static func url(in bundle: Bundle = .main, key: String = "APIHost") throws -> URL {
        try url(host: bundle.object(forInfoDictionaryKey: key) as? String)
    }

    static func url(host: String?) throws -> URL {
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_~:/")
        guard let host, !host.isEmpty, host.unicodeScalars.allSatisfy(allowed.contains), !host.contains("//"),
              let url = URL(string: "https://\(host)"), url.host?.isEmpty == false else { throw NetworkError.invalidURL }
        return url
    }
}
