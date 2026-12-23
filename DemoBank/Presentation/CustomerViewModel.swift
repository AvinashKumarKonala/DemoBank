//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Observation

/// Shared by the Home and Profile tabs, so the customer is requested only once.
@MainActor
@Observable
final class CustomerViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded(Customer)
        case failed(String)
    }

    private(set) var state: State = .idle
    private(set) var refreshError: String?
    let accounts: [Account]

    private let fetchCustomer: FetchCustomerUseCase

    init(fetchCustomer: FetchCustomerUseCase, getAccounts: GetAccountsUseCase) {
        self.fetchCustomer = fetchCustomer
        self.accounts = getAccounts.execute()
    }

    func loadIfNeeded() async {
        guard state == .idle else { return }
        await load()
    }

    func load() async {
        guard state != .loading else { return }

        // Keep existing data on screen while refreshing.
        let hasData = if case .loaded = state { true } else { false }
        if !hasData { state = .loading }
        refreshError = nil

        do {
            state = .loaded(try await fetchCustomer.execute())
        } catch {
            if hasData {
                refreshError = "Could not refresh. Pull down to try again."
            } else {
                state = .failed("Could not load your details. Please check your connection.")
            }
        }
    }
}
