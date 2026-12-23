//
//  Domain
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

protocol AuthRepository {
    func isValid(username: String, password: String) -> Bool
}

protocol CustomerRepository {
    func fetchCustomers() async throws -> [Customer]
}

protocol AccountRepository {
    func accounts() -> [Account]
}
