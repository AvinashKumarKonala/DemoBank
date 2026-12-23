//
//  Data
//  DemoBank
//
//  Created by Avinash on 23/12/26.
//

import Foundation

private struct UserDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String

    func toDomain() -> Customer {
        Customer(id: id, name: name, username: username, email: email)
    }
}

struct RemoteCustomerRepository: CustomerRepository {
    var session: URLSession = .shared

    func fetchCustomers() async throws -> [Customer] {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([UserDTO].self, from: data).map { $0.toDomain() }
    }
}
