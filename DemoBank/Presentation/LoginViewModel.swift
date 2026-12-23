//
//  Presentation
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?

    private let login: LoginUseCase
    private let onSuccess: () -> Void

    init(login: LoginUseCase, onSuccess: @escaping () -> Void) {
        self.login = login
        self.onSuccess = onSuccess
    }

    func submit() {
        do {
            try login.execute(username: username, password: password)
            errorMessage = nil
            onSuccess()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
