//
//  App
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

/// Creates the concrete dependencies and injects them into view models.
@MainActor
struct AppContainer {
    private let authRepository: AuthRepository = MockAuthRepository()
    private let customerRepository: CustomerRepository = RemoteCustomerRepository()
    private let accountRepository: AccountRepository = MockAccountRepository()

    func makeLoginViewModel(onSuccess: @escaping () -> Void) -> LoginViewModel {
        LoginViewModel(
            login: LoginUseCase(repository: authRepository),
            onSuccess: onSuccess
        )
    }

    func makeCustomerViewModel() -> CustomerViewModel {
        CustomerViewModel(
            fetchCustomer: FetchCustomerUseCase(repository: customerRepository),
            getAccounts: GetAccountsUseCase(repository: accountRepository)
        )
    }
}
