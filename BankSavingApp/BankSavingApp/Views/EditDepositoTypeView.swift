//
//  EditDepositoTypeView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUI

struct EditDepositoTypeView: View {

    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = DepositoTypeViewModel()

    let deposito: DepositoType

    @State private var name: String
    @State private var yearlyReturn: String

    init(deposito: DepositoType) {
        self.deposito = deposito
        _name = State(initialValue: deposito.name)
        _yearlyReturn = State(initialValue: String(deposito.yearlyReturn))
    }

    var body: some View {
        Form {
            Section("Deposito Info") {
                TextField("Deposito Name", text: $name)

                TextField("Yearly Return (%)", text: $yearlyReturn)
                    .keyboardType(.decimalPad)
            }

            Section {
                Button {
                    Task {
                        await updateDeposito()
                        dismiss()
                    }
                } label: {
                    Text("Update Deposito")
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .buttonStyle(.borderedProminent)
                .disabled(!isValid)
            }
        }
        .navigationTitle("Edit Deposito")
    }

    private var isValid: Bool {
        !name.isEmpty && Double(yearlyReturn) != nil
    }

    private func updateDeposito() async {
        let updated = DepositoType(
            id: deposito.id,
            name: name,
            yearlyReturn: Double(yearlyReturn)!
        )
        await vm.update(updated)
    }
}
