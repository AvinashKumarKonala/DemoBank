//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

/// Handles the loading and error states for screens that need customer data.
struct CustomerStateView<Content: View>: View {
    let viewModel: CustomerViewModel
    @ViewBuilder let content: (Customer) -> Content

    var body: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading...")
        case .failed(let message):
            VStack(spacing: 16) {
                Text(message)
                    .multilineTextAlignment(.center)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        case .loaded(let customer):
            content(customer)
        }
    }
}
