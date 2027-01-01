//
//  AppCollectionLayout.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import SwiftUI

/// Use native list styling on .list, or choose a stack or grid for custom layouts.
public enum AppCollectionLayout {
    case list
    case vStack
    case hStack
    case lazyVStack
    case lazyHStack
    case lazyVGrid(columns: [GridItem])
    case lazyHGrid(rows: [GridItem])

    var axis: Axis.Set {
        switch self {
        case .hStack, .lazyHStack, .lazyHGrid: .horizontal
        default: .vertical
        }
    }
}
