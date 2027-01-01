//
//  AppPicker.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A row that picks one value from a list.
public struct AppPicker<Value: Hashable>: View {
    private let title: any LocalizedText
    private let options: [Value]
    @Binding private var selection: Value
    private let label: (Value) -> AppText

    public init(
        title: any LocalizedText,
        options: [Value],
        selection: Binding<Value>,
        label: @escaping (Value) -> AppText
    ) {
        self.title = title
        self.options = options
        _selection = selection
        self.label = label
    }

    public var body: some View {
        Picker(selection: $selection) {
            ForEach(options, id: \.self) { label($0).tag($0) }
        } label: {
            AppText(title)
        }
    }
}

#Preview {
    Form {
        AppPicker(title: L10n.homeWelcome, options: AppLanguage.allCases, selection: .constant(AppLanguage.fallback)) {
            AppText(verbatim: $0.nativeName)
        }
    }
}
