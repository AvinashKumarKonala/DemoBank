//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct HomeView: View {
    let viewModel: CustomerViewModel

    var body: some View {
        NavigationStack {
            CustomerStateView(viewModel: viewModel) { customer in
                List {
                    if let error = viewModel.refreshError {
                        Text(error).foregroundStyle(.red)
                    }

                    Section {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Welcome, \(customer.name)")
                                .font(.headline)
                            Text("@\(customer.username)")
                            Text(customer.email)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Section("Accounts") {
                        ForEach(viewModel.accounts) { account in
                            NavigationLink(value: account) {
                                AccountRow(account: account)
                            }
                        }
                    }
                }
                .refreshable { await viewModel.load() }
                .navigationDestination(for: Account.self) { account in
                    AccountDetailsView(account: account, customerName: customer.name)
                }
            }
            .navigationTitle("Home")
        }
    }
}

private struct AccountRow: View {
    let account: Account

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(account.kind.rawValue)
                .font(.headline)
            Text(account.maskedNumber)
                .foregroundStyle(.secondary)
                .accessibilityLabel("Ending in \(account.lastFourDigits)")
            Text(account.formattedBalance)
                .font(.title3.bold())
        }
        .accessibilityElement(children: .combine)
    }
}
