//
//  VerbatimText.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Text that is never translated, such as a version number.
public struct VerbatimText: LocalizedText {
    private let string: String

    public init(_ string: String) {
        self.string = string
    }

    public func text(in locale: Locale) -> String { string }
}
