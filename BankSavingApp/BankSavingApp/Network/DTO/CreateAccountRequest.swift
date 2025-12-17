//
//  CreateAccountRequest.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 17/12/25.
//

import Foundation

struct CreateAccountRequest: Codable {
    let customerId: Int
    let depositoTypeId: Int
    let initialDeposit: Double?
}
