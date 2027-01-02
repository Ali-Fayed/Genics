//
//  ItemDetailViewPreviews.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Presentation
import SwiftUI

#Preview {
    NavigationStack { ItemDetailView(viewModel: SceneContainer(app: AppContainer()).homeFactory.makeItemDetail(id: 1)) }
}

#Preview {
    NavigationStack { ItemDetailView(viewModel: SceneContainer(app: AppContainer()).homeFactory.makeItemDetail(id: 0)) }
}
