//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct PlaceholderView: View {
    let title: String
    let systemImage: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                title,
                systemImage: systemImage,
                description: Text("Coming soon")
            )
            .navigationTitle(title)
        }
    }
}
