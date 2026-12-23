//
//  DemoBankTests
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import XCTest
@testable import DemoBank

final class LoginUseCaseTests: XCTestCase {
    private let login = LoginUseCase(repository: MockAuthRepository())

    func testValidCredentialsSucceed() {
        XCTAssertNoThrow(try login.execute(username: "testuser", password: "Password123"))
    }

    func testInvalidCredentialsReturnError() {
        XCTAssertThrowsError(try login.execute(username: "testuser", password: "wrong")) { error in
            XCTAssertEqual(error as? LoginError, .invalidCredentials)
        }
    }

    func testEmptyUsernameReturnsError() {
        XCTAssertThrowsError(try login.execute(username: "  ", password: "Password123")) { error in
            XCTAssertEqual(error as? LoginError, .emptyUsername)
        }
    }
}

@MainActor
final class CustomerViewModelTests: XCTestCase {
    private let customer = Customer(id: 1, name: "Test User", username: "testuser", email: "test@example.com")

    func testSuccessfulResponseShowsCustomer() async {
        let viewModel = makeViewModel(result: .success([customer]))

        await viewModel.load()

        XCTAssertEqual(viewModel.state, .loaded(customer))
    }

    func testFailureShowsErrorState() async {
        let viewModel = makeViewModel(result: .failure(URLError(.notConnectedToInternet)))

        await viewModel.load()

        guard case .failed = viewModel.state else {
            return XCTFail("Expected failed state, got \(viewModel.state)")
        }
    }

    private func makeViewModel(result: Result<[Customer], Error>) -> CustomerViewModel {
        CustomerViewModel(
            fetchCustomer: FetchCustomerUseCase(repository: FakeCustomerRepository(result: result)),
            getAccounts: GetAccountsUseCase(repository: MockAccountRepository())
        )
    }
}

private struct FakeCustomerRepository: CustomerRepository {
    let result: Result<[Customer], Error>

    func fetchCustomers() async throws -> [Customer] {
        try result.get()
    }
}
