//
//  Domain
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

enum LoginError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername: "Please enter your username."
        case .emptyPassword: "Please enter your password."
        case .invalidCredentials: "Incorrect username or password."
        }
    }
}

struct LoginUseCase {
    let repository: AuthRepository

    func execute(username: String, password: String) throws {
        let username = username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !username.isEmpty else { throw LoginError.emptyUsername }
        guard !password.isEmpty else { throw LoginError.emptyPassword }
        guard repository.isValid(username: username, password: password) else {
            throw LoginError.invalidCredentials
        }
    }
}

enum CustomerError: Error {
    case notFound
}

struct FetchCustomerUseCase {
    let repository: CustomerRepository

    /// The first user returned is treated as the signed-in customer.
    func execute() async throws -> Customer {
        guard let customer = try await repository.fetchCustomers().first else {
            throw CustomerError.notFound
        }
        return customer
    }
}

struct GetAccountsUseCase {
    let repository: AccountRepository

    func execute() -> [Account] {
        repository.accounts()
    }
}
