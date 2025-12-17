//
//  SelectAccountView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct SelectAccountView: View {

    let customer: Customer
    let action: TransactionAction

    @StateObject private var vm = AccountViewModel()

    var body: some View {
        List(vm.accounts.filter { $0.customer.id == customer.id }) { account in
            NavigationLink {
                destinationView(account: account)
            } label: {
                VStack(alignment: .leading) {
                    Text("Account #\(account.id)")
                    Text("Balance: Rp \(account.balance)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle(customer.name)
        .onAppear {
            Task { await vm.fetchAccounts() }
        }
    }

    @ViewBuilder
    private func destinationView(account: Account) -> some View {
        switch action {
        case .deposit:
            DepositView(accountId: account.id )

        case .withdraw:
            WithdrawView(accountId: account.id)

        case .history:
            TransactionHistoryView(
                accountId: account.id,
                accountName: customer.name
            )
        }
    }
}
