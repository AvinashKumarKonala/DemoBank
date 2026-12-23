//
//  Data
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

struct MockAuthRepository: AuthRepository {
    func isValid(username: String, password: String) -> Bool {
        username == "testuser" && password == "Password123"
    }
}

struct MockAccountRepository: AccountRepository {
    func accounts() -> [Account] {
        [
            Account(kind: .current, lastFourDigits: "1234", balance: 5250),
            Account(kind: .savings, lastFourDigits: "5678", balance: 12750),
            Account(kind: .creditCard, lastFourDigits: "9012", balance: 1200)
        ]
    }
}
