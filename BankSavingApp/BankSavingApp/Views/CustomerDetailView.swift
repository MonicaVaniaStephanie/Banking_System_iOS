//
//  CustomerDetailView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct CustomerDetailView: View {

    let customer: Customer

    var body: some View {
        VStack(spacing: 16) {
            Text("Customer Detail")
                .font(.title)

            Text("ID: \(customer.id)")
            Text("Name: \(customer.name)")
        }
        .padding()
    }
}


