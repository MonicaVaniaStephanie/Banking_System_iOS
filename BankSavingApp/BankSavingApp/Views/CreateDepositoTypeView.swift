//
//  CreateDepositoTypeView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUI

struct CreateDepositoTypeView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var yearlyReturn = ""

    @StateObject private var vm = DepositoTypeViewModel()

    var body: some View {
        Form {
            Section("Deposito Type") {
                TextField("Name", text: $name)
                TextField("Yearly Return (%)", text: $yearlyReturn)
                    .keyboardType(.decimalPad)
            }

            Button("Save") {
                Task {
                    await vm.create(
                        name: name,
                        yearlyReturn: Double(yearlyReturn) ?? 0
                    )
                    dismiss()
                }
            }
            .disabled(name.isEmpty || yearlyReturn.isEmpty)
        }
        .navigationTitle("New Deposito Type")
    }
}
