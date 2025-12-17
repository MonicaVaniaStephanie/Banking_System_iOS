//
//  DepositView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUICore
import SwiftUI

struct DepositView: View {

    let accountId: Int
    @State private var amount = ""
    @StateObject private var vm = TransactionViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            TextField("Amount", text: $amount)
                .keyboardType(.decimalPad)
        }
        Button {
            Task {
                await vm.deposit(
                    accountId: accountId,
                    amount: Double(amount) ?? 0
                )
                dismiss()
            }
        } label: {
            Text("Deposit")
                .frame(maxWidth: .infinity)
        .disabled(amount.isEmpty)
        }
        .navigationTitle("Deposit")
    }
}
