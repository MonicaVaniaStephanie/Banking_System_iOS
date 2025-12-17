//
//  Account.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

struct Account: Codable, Identifiable {
    let id: Int
    let balance: Double
    let customer: Customer
    let depositoType: DepositoType
}
