//
//  EditAccountView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct EditAccountView: View {

    let account: Account

    var body: some View {
        Form {
            Section("Account Info") {
                Text("Account ID: \(account.id)")
                Text("Balance: \(account.balance)")
                Text("Deposito: \(account.depositoType.name)")
            }
        }
        .navigationTitle("Account Detail")
    }
}
