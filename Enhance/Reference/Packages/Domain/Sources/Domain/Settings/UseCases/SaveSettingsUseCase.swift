//
//  SaveSettingsUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Saves what the user chose in Settings.
public nonisolated struct SaveSettingsUseCase {
    public let repository: any SettingsRepository

    public init(repository: any SettingsRepository) {
        self.repository = repository
    }

    /// Saves the settings.
    public func execute(_ settings: AppSettings) {
        repository.save(settings)
    }
}
