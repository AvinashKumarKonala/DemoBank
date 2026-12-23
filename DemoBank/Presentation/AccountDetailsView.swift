//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import SwiftUI

struct AccountDetailsView: View {
    let account: Account
    let customerName: String

    var body: some View {
        List {
            LabeledContent("Account Holder", value: customerName)
            LabeledContent("Account Type", value: account.kind.rawValue)
            LabeledContent("Account Number", value: account.maskedNumber)
            LabeledContent("Available Balance", value: account.formattedBalance)
        }
        .navigationTitle(account.kind.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}
