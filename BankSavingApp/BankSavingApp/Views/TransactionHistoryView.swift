//
//  TransactionHistoryView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUICore
import SwiftUI

struct TransactionHistoryView: View {

    let accountId: Int
    let accountName: String

    @StateObject private var vm = TransactionViewModel()

    var body: some View {
        List(vm.transactions) { tx in
            VStack(alignment: .leading) {
                Text(tx.type)
                    .font(.headline)

                Text("Amount: Rp \(tx.amount)")
                Text("Ending Balance: Rp \(tx.endingBalance)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .navigationTitle(accountName)
        .onAppear {
            Task {
                await vm.fetchHistory(accountId: accountId)
            }
        }
    }
}
