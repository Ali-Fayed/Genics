//
//  HomeViewPreviews.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Presentation
import SwiftUI

#Preview {
    NavigationStack { HomeView(viewModel: SceneContainer(app: AppContainer()).homeViewModel) }
}

#Preview(traits: .fixedLayout(width: 1_000, height: 700)) {
    NavigationStack { HomeView(viewModel: SceneContainer(app: AppContainer()).homeViewModel) }
}
