//
//  Transaction.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

struct Transaction: Codable, Identifiable {
    let id: Int
    let type: String
    let amount: Double
    let date: String
    let endingBalance: Double
}
