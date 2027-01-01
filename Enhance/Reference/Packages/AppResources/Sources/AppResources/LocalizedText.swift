//
//  LocalizedText.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Text a component can show. The app's own keys conform to this, so components never need to know them.
public protocol LocalizedText: Sendable {
    /// The text in the language of a locale.
    func text(in locale: Locale) -> String
}
