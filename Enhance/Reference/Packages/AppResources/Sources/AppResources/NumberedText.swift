//
//  NumberedText.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// A text with a number in it, such as "Example 2".
public struct NumberedText: LocalizedText {
    private let key: L10n
    private let number: Int

    public init(key: L10n, number: Int) {
        self.key = key
        self.number = number
    }

    public func text(in locale: Locale) -> String {
        String(format: key.text(in: locale), locale: locale, number)
    }
}
