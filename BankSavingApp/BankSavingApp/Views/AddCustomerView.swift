//
//  AddCustomerView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct AddCustomerView: View {

    @StateObject private var vm = CustomerViewModel()
    @State private var name = ""

    var body: some View {
        Form {
            Section(header: Text("Customer Info")) {
                TextField("Customer Name", text: $name)
            }

            Section {
                Button {
                    Task {
                        await vm.createCustomer(name: name)
                        name = ""
                    }
                } label: {
                    HStack {
                        Spacer()
                        Text("Save Customer")
                        Spacer()
                    }
                }
                .disabled(name.isEmpty)
            }

            if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }
        }
        .navigationTitle("Add Customer")
    }
}
