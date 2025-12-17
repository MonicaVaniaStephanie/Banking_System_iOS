//
//  DepositoTypeListView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import SwiftUICore
import SwiftUI

struct DepositoTypeListView: View {

    @StateObject private var vm = DepositoTypeViewModel()

    var body: some View {
        List {
            ForEach(vm.depositoTypes) { depo in
                NavigationLink {
                    EditDepositoTypeView(deposito: depo)
                } label: {
                    VStack(alignment: .leading) {
                        Text(depo.name).font(.headline)
                        Text("Return: \(depo.yearlyReturn)% / year")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    let depo = vm.depositoTypes[index]
                    Task {
                        await vm.delete(id: depo.id)
                    }
                }
            }
        }
        .navigationTitle("Deposito Types")
        .toolbar {
            NavigationLink {
                CreateDepositoTypeView()
            } label: {
                Image(systemName: "plus")
            }
        }
        .task {
            await vm.fetchDepositoTypes()
        }
    }
}
