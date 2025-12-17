//
//  AccountListView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct AccountListView: View {

    @StateObject private var vm = AccountViewModel()

    var body: some View {
        List {
            ForEach(vm.accounts) { account in
                VStack(alignment: .leading, spacing: 6) {
                    Text("Account ID: \(account.id)")
                        .font(.headline)

                    Text("Customer: \(account.customer.name)")
                    Text("Deposito: \(account.depositoType.name)")
                    Text("Balance: Rp \(account.balance, specifier: "%.0f")")
                }
            }
            .onDelete { indexSet in
                Task {
                    for index in indexSet {
                        let account = vm.accounts[index]
                        await vm.deleteAccount(id: account.id)
                    }
                }
            }
        }
        .navigationTitle("Accounts")
        .toolbar {
            NavigationLink {
                OpenAccountView()
            } label: {
                Image(systemName: "plus")
            }
        }
        .task {
            await vm.fetchAccounts()
        }
    }
}

