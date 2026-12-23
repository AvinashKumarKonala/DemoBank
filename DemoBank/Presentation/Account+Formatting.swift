//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

extension Account {
    var formattedBalance: String {
        balance.formatted(.currency(code: "GBP").locale(Locale(identifier: "en_GB")))
    }
}
