//
//  OpenAccountView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUICore
import SwiftUI

struct OpenAccountView: View {

    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = AccountViewModel()

    @State private var customerId = ""
    @State private var depositoTypeId = ""
    @State private var balance = ""

    var body: some View {
        Form {
            Section("Account Info") {
                TextField("Customer ID", text: $customerId)
                .keyboardType(.numberPad)

                TextField("Deposito Type ID", text: $depositoTypeId)
                .keyboardType(.numberPad)

                TextField("Initial Balance", text: $balance)
                .keyboardType(.decimalPad)
            }

        Button {
            Task {
                await vm.createAccount(
                    customerId: Int(customerId)!,
                    depositoTypeId: Int(depositoTypeId)!,
                    initialDeposit: Double(balance)
                )
                dismiss()
            }
        } label: {
            Text("Create Account")
                .frame(maxWidth: .infinity)
            }
        .disabled(customerId.isEmpty || depositoTypeId.isEmpty)
        }
        .navigationTitle("New Account")
    }
}

