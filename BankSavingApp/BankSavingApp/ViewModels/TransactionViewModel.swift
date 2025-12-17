//
//  TransactionViewModel.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

@MainActor
class TransactionViewModel: ObservableObject {
    
    @Published var transactions: [Transaction] = []
    @Published var withdrawResult: WithdrawResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Deposit
    func deposit(accountId: Int, amount: Double) async {
        await execute(
            path: "/transactions/deposit",
            accountId: accountId,
            amount: amount
        )
    }
    
    // MARK: - Withdraw    
    func withdraw(accountId: Int, amount: Double, months: Int) async {
        isLoading = true
        errorMessage = nil
        withdrawResult = nil
        
        let body = WithdrawRequest(
            amount: amount,
            months: months
        )
        
        do {
            let response = try await APIClient.shared.withdraw(
                accountId: accountId,
                body: body
            )
            withdrawResult = response
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }

    private func execute(path: String, accountId: Int, amount: Double) async {
        isLoading = true
        errorMessage = nil

        let request = DepositWithdrawRequest(
            accountId: accountId,
            amount: amount
        )

        do {
            let transaction: Transaction = try await APIClient.shared.post(
                path: path,
                body: request
            )
            transactions.insert(transaction, at: 0)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - History
    func fetchHistory(accountId: Int) async {
        do {
            let result: [Transaction] = try await APIClient.shared.get(
                path: "/transactions/history/\(accountId)",
                response: [Transaction].self
            )
            transactions = result
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

