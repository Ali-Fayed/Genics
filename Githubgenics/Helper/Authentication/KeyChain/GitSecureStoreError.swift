//
//  GitSecureStoreError.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import Foundation

enum GitSecureStoreError: Error {
  case stringToDataConversionError
  case dataToStringConversionError
  case unhandledError(message: String)
}

// MARK: - LocalizedError

extension GitSecureStoreError: LocalizedError {
  var errorDescription: String? {
    switch self {
    case .stringToDataConversionError:
      return NSLocalizedString("String to Data conversion error", comment: "")
    case .dataToStringConversionError:
      return NSLocalizedString("Data to String conversion error", comment: "")
    case .unhandledError(let message):
      return NSLocalizedString(message, comment: "")
    }
  }
}
