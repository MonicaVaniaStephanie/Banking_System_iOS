//
//  EditCustomerView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct EditCustomerView: View {

    @State private var name: String
    let customer: Customer
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = CustomerViewModel()

    init(customer: Customer) {
        self.customer = customer
        _name = State(initialValue: customer.name)
    }

    var body: some View {
        Form {
            TextField("Customer Name", text: $name)

            Button("Save Changes") {
                Task {
                    let updated = Customer(id: customer.id, name: name)
                    await vm.updateCustomer(updated)
                    dismiss()
                }
            }
        }
        .navigationTitle("Edit Customer")
    }
}
