//
//  OpenAccountRequest.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

struct OpenAccountRequest: Codable {
    let customerId: Int
    let depositoTypeId: Int
    let initialDeposit: Double
}
