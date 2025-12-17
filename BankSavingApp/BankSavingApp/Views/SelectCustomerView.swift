//
//  SelectCustomerView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct SelectCustomerView: View {

    let action: TransactionAction
    @StateObject private var vm = CustomerViewModel()

    var body: some View {
        List(vm.customers) { customer in
            NavigationLink {
                SelectAccountView(customer: customer, action: action)
            } label: {
                VStack(alignment: .leading) {
                    Text(customer.name).font(.headline)
                    Text("Customer ID: \(customer.id)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle("Select Customer")
        .onAppear {
            vm.fetchCustomers()
        }
    }
}
