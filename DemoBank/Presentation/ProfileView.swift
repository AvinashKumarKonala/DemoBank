//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct ProfileView: View {
    let viewModel: CustomerViewModel
    let onLogout: () -> Void

    var body: some View {
        NavigationStack {
            VStack {
                CustomerStateView(viewModel: viewModel) { customer in
                    List {
                        LabeledContent("Name", value: customer.name)
                        LabeledContent("Username", value: customer.username)
                        LabeledContent("Email", value: customer.email)
                    }
                }
                .frame(maxHeight: .infinity)

                Button("Logout", role: .destructive, action: onLogout)
                    .padding()
            }
            .navigationTitle("Profile")
        }
    }
}
