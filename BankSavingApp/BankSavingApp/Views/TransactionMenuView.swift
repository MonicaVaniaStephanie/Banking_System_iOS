//
//  TransactionMenuView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct TransactionMenuView: View {
    var body: some View {
        List {
            NavigationLink("Deposit") {
                SelectCustomerView(action: .deposit)
            }

            NavigationLink("Withdraw") {
                SelectCustomerView(action: .withdraw)
            }

            NavigationLink("Transaction History") {
                SelectCustomerView(action: .history)
            }
        }
        .navigationTitle("Transactions")
    }
}
