//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var viewModel: CustomerViewModel
    private let onLogout: () -> Void

    init(viewModel: CustomerViewModel, onLogout: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onLogout = onLogout
    }

    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem { Label("Home", systemImage: "house") }

            PlaceholderView(title: "Payments", systemImage: "arrow.left.arrow.right")
                .tabItem { Label("Payments", systemImage: "arrow.left.arrow.right") }

            PlaceholderView(title: "Cards", systemImage: "creditcard")
                .tabItem { Label("Cards", systemImage: "creditcard") }

            ProfileView(viewModel: viewModel, onLogout: onLogout)
                .tabItem { Label("Profile", systemImage: "person") }
        }
        .task { await viewModel.loadIfNeeded() }
    }
}
