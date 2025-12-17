//
//  WithdrawView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct WithdrawView: View {

    @State private var amount = ""
    @State private var months = ""

    @StateObject private var vm = TransactionViewModel()
    let accountId: Int

    var body: some View {
        Form {

            Section("Withdraw Info") {
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)

                TextField("Months", text: $months)
                    .keyboardType(.numberPad)
            }

            Button {
                submit()
            } label: {
                if vm.isLoading {
                    ProgressView()
                } else {
                    Text("Withdraw")
                }
            }
            .frame(maxWidth: .infinity)
            .buttonStyle(.borderedProminent)
            .disabled(vm.isLoading)

            if let result = vm.withdrawResult {
                Section("Result") {
                    Text("Withdrawn Amount: \(result.withdrawnAmount)")
                    Text("Interest Earned: \(result.interestEarned)")
                    Text("Ending Balance: \(result.balanceAfterWithdraw)")
                }
            }

            if let error = vm.errorMessage {
                Section {
                    Text(error)
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle("Withdraw")
    }

    private func submit() {
        guard
            let amountValue = Double(amount),
            let monthsValue = Int(months),
            amountValue > 0,
            monthsValue > 0
        else {
            vm.errorMessage = "Invalid amount or months"
            return
        }

        Task {
            await vm.withdraw(
                accountId: accountId,
                amount: amountValue,
                months: monthsValue
            )
        }
    }
}
