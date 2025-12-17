//
//  AccountViewModel.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

@MainActor
class AccountViewModel: ObservableObject {

    @Published var accounts: [Account] = []
    @Published var errorMessage: String?

    // GET ALL ACCOUNTS
    func fetchAccounts() async {
        do {
            let result: [Account] = try await APIClient.shared.get(
                path: "/accounts",
                response: [Account].self
            )
            self.accounts = result
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }

    func createAccount(
            customerId: Int,
            depositoTypeId: Int,
            initialDeposit: Double?
        ) async {

            let req = CreateAccountRequest(
                customerId: customerId,
                depositoTypeId: depositoTypeId,
                initialDeposit: initialDeposit
            )

            do {
                _ = try await APIClient.shared.post(
                    path: "/accounts",
                    body: req
                ) as Account

                await fetchAccounts()
            } catch {
                errorMessage = error.localizedDescription
            }
        }

    // DELETE ACCOUNT
    func deleteAccount(id: Int) async {
        do {
            try await withCheckedThrowingContinuation { continuation in
                APIClient.shared.delete(path: "/accounts/\(id)") { (_: Result<Void, Error>) in
                    continuation.resume()
                }
            }
            await fetchAccounts()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
