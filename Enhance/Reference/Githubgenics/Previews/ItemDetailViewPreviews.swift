//
//  ItemDetailViewPreviews.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Presentation
import SwiftUI

#Preview {
    NavigationStack { ItemDetailView(viewModel: SceneContainer(app: AppContainer()).homeFactory.makeItemDetail(id: 1)) }
}

#Preview {
    NavigationStack { ItemDetailView(viewModel: SceneContainer(app: AppContainer()).homeFactory.makeItemDetail(id: 0)) }
}
