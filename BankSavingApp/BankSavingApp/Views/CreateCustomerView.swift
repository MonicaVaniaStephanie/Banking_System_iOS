//
//  CreateCustomerView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct CreateCustomerView: View {
    
    @State private var name = ""
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = CustomerViewModel()
    
    var body: some View {
        VStack {
            Form {
                Section("Customer Info") {
                    TextField("Customer Name", text: $name)
                }
            }
            
            Button("Save Customer") {
                Task {
                    await vm.createCustomer(name: name)
                    dismiss()
                }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
            .disabled(name.isEmpty)
        }
        .navigationTitle("New Customer")
    }

}
