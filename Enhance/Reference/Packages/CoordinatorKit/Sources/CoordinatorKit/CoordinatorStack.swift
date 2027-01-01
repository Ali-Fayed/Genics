//
//  CoordinatorStack.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import SwiftUI

/// A flow's navigation stack: its first screen, and the only place that turns its routes into screens.
public struct CoordinatorStack<Flow: Coordinator, Root: View, Destination: View>: View {
    @Bindable private var coordinator: Flow
    private let root: Root
    private let destination: (Flow.Route) -> Destination

    public init(
        _ coordinator: Flow,
        @ViewBuilder destination: @escaping (Flow.Route) -> Destination,
        @ViewBuilder root: () -> Root
    ) {
        self.coordinator = coordinator
        self.destination = destination
        self.root = root()
    }

    public var body: some View {
        NavigationStack(path: $coordinator.path) {
            root.navigationDestination(for: Flow.Route.self, destination: destination)
        }
    }
}
