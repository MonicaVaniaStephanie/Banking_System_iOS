//
//  WithdrawResponse.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

struct WithdrawResponse: Codable {
    let withdrawnAmount: Double
    let interestEarned: Double
    let balanceAfterWithdraw: Double
}
