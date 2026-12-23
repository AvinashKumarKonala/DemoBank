//
//  App
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct RootView: View {
    let container: AppContainer
    @State private var isLoggedIn = false

    var body: some View {
        Group {
            if isLoggedIn {
                MainTabView(
                    viewModel: container.makeCustomerViewModel(),
                    onLogout: { isLoggedIn = false }
                )
            } else {
                LoginView(
                    viewModel: container.makeLoginViewModel { isLoggedIn = true }
                )
            }
        }
        .animation(.easeInOut, value: isLoggedIn)
    }
}
