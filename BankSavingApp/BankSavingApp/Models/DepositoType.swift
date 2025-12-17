//
//  DepositoType.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

struct DepositoType: Codable, Identifiable {
    let id: Int
    let name: String
    let yearlyReturn: Double
}
