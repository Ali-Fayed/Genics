//
//  HomeViewPreviews.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Presentation
import SwiftUI

#Preview {
    NavigationStack { HomeView(viewModel: SceneContainer(app: AppContainer()).homeViewModel) }
}

#Preview(traits: .fixedLayout(width: 1_000, height: 700)) {
    NavigationStack { HomeView(viewModel: SceneContainer(app: AppContainer()).homeViewModel) }
}
