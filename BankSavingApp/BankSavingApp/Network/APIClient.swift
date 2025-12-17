//
//  APIClient.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

final class APIClient {

    static let shared = APIClient()
    private init() {}

    private let baseURL = "http://localhost:8080"

    // MARK: - GET
    func get<T: Decodable>(
        path: String,
        response: T.Type
    ) async throws -> T {
        guard let url = URL(string: baseURL + path) else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let (data, responseObj) = try await URLSession.shared.data(for: request)
        guard let http = responseObj as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }

    // MARK: - POST with JSON body
    func post<T: Encodable, U: Decodable>(
            path: String,
            body: T
        ) async throws -> U {

            guard let url = URL(string: baseURL + path) else {
                throw URLError(.badURL)
            }

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try JSONEncoder().encode(body)

            let (data, response) = try await URLSession.shared.data(for: request)

            guard let http = response as? HTTPURLResponse,
                  (200...299).contains(http.statusCode) else {
                throw URLError(.badServerResponse)
            }

            return try JSONDecoder().decode(U.self, from: data)
        }

    // MARK: - POST without body (RequestParam)
    func postWithoutBody<T: Decodable>(
        path: String
    ) async throws -> T {

        guard let url = URL(string: baseURL + path) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }

    // MARK: - DELETE
    func delete<T>(
        path: String,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        guard let url = URL(string: baseURL + path) else {
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }

            DispatchQueue.main.async {
                completion(.success(() as! T))
            }
        }.resume()
    }
    
    func fetchDepositoTypes() async throws -> [DepositoType] {
        try await get(
            path: "/deposito-types",
            response: [DepositoType].self
        )
    }

    func createDepositoType(_ dto: DepositoTypeCreateRequest) async throws -> DepositoType {
        try await post(
            path: "/deposito-types",
            body: dto
        )
    }
    
    func put<T: Encodable, U: Decodable>(
        path: String,
        body: T
    ) async throws -> U {

        guard let url = URL(string: baseURL + path) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(U.self, from: data)
    }
    
    // MARK: - Deposit
    func deposit(accountId: Int, amount: Double) async throws -> Transaction {
        let body: [String: Any] = [
            "accountId": accountId,
            "amount": amount
        ]

        let data = try JSONSerialization.data(withJSONObject: body)

        var request = URLRequest(url: URL(string: baseURL + "/transactions/deposit")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = data

        let (resData, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(Transaction.self, from: resData)
    }
    
    // MARK: - Withdraw
    func withdraw(
        accountId: Int,
        body: WithdrawRequest
    ) async throws -> WithdrawResponse {

        try await post(
            path: "/transactions/withdraw/\(accountId)",
            body: body
        )
    }
    
    // MARK: - Transaction History
    func fetchTransactions(accountId: Int) async throws -> [Transaction] {
        try await get(
            path: "/transactions/history/\(accountId)",
            response: [Transaction].self
        )
    }


}
