//
//  HomeView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

//import SwiftUI
//
//struct HomeView: View {
//    var body: some View {
//        List {
//            NavigationLink("Customers") {
//                CustomerListView()
//            }
//
//            NavigationLink("Accounts") {
//                AccountListView()
//            }
//
//            NavigationLink("Open New Account") {
//                OpenAccountView()
//            }
//
//            NavigationLink("Withdraw") {
//                WithdrawView(accountId : 1)
//            }
//
//            NavigationLink("Transaction History") {
//                TransactionHistoryView()
//            }
//        }
//        .navigationTitle("Bank Saving App")
//    }
//}

import SwiftUI

struct HomeView: View {

    var body: some View {
        List {
            Section("Menu") {

                NavigationLink {
                    CustomerListView()
                } label: {
                    Label("Customers", systemImage: "person.2")
                }

                NavigationLink {
                    AccountListView()
                } label: {
                    Label("Accounts", systemImage: "banknote")
                }

                NavigationLink {
                    DepositoTypeListView()
                } label: {
                    Label("Deposito Types", systemImage: "percent")
                }

                NavigationLink {
                    TransactionMenuView()
                } label: {
                    Label("Transactions", systemImage: "arrow.left.arrow.right")
                }
            }
        }
        .navigationTitle("Bank Saving System")
    }
}

