//
//  App
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

@main
struct DemoBankApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
