//
//  Domain
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

struct Customer: Equatable {
    let id: Int
    let name: String
    let username: String
    let email: String
}

struct Account: Identifiable, Hashable {
    enum Kind: String {
        case current = "Current Account"
        case savings = "Savings Account"
        case creditCard = "Credit Card"
    }

    let kind: Kind
    let lastFourDigits: String
    let balance: Decimal

    var id: String { lastFourDigits }
    var maskedNumber: String { "**** \(lastFourDigits)" }
}
