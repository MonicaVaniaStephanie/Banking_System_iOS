//
//  WithdrawRequest.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

struct WithdrawRequest: Codable {
    let amount: Double
    let months: Int
}
