//
//  CustomerListView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

//import SwiftUI
//
//struct CustomerListView: View {
//
//    @StateObject private var vm = CustomerViewModel()
//
//    var body: some View {
//        List {
//            ForEach(vm.customers) { customer in
//                VStack(alignment: .leading, spacing: 8) {
//                    Text(customer.name)
//                        .font(.headline)
//
//                    Text("ID: \(customer.id)")
//                        .font(.subheadline)
//                        .foregroundColor(.gray)
//                }
//                .padding(.vertical, 8)
//            }
//            .onDelete { indexSet in
//                for index in indexSet {
//                    let customer = vm.customers[index]
//                    vm.deleteCustomer(id: customer.id)
//                }
//            }
//        }
//        .navigationTitle("Customers")
//        .toolbar {
//            ToolbarItem(placement: .navigationBarTrailing) {
//                NavigationLink {
//                    CreateCustomerView()
//                } label: {
//                    Image(systemName: "plus")
//                }
//            }
//        }
//        .onAppear {
//            vm.fetchCustomers()
//        }
//    }
//}

import SwiftUI

struct CustomerListView: View {

    @StateObject private var vm = CustomerViewModel()

    var body: some View {
        List {
            ForEach(vm.customers) { customer in
                NavigationLink {
                    EditCustomerView(customer: customer)
                } label: {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(customer.name)
                            .font(.headline)

                        Text("ID: \(customer.id)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 6)
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    let customer = vm.customers[index]
                    vm.deleteCustomer(id: customer.id)
                }
            }
        }
        .navigationTitle("Customers")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink {
                    CreateCustomerView()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .onAppear {
            vm.fetchCustomers()
        }
    }
}
