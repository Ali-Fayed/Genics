//
//  HomeFlowView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import DataLayer
import Presentation
import CoordinatorKit
import SwiftUI

/// The Home flow: its first screen, and the only place that turns its routes into screens.
struct HomeFlowView: View {
    let coordinator: HomeCoordinator
    let viewModel: HomeViewModel
    let factory: HomeFactory

    var body: some View {
        CoordinatorStack(coordinator) { route in
            switch route {
            case .users: UsersView(viewModel: factory.makeUsers())
            case .item(let id): ItemDetailView(viewModel: factory.makeItemDetail(id: id))
            }
        } root: {
            HomeView(viewModel: viewModel)
        }
    }
}
