//
//  Endpoint.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

enum Endpoint {
    static let baseURL = "http://localhost:8080"

    static let customers = "/customers"
    static let openAccount = "/new-account/open"
    static let deposit = "/transactions/deposit"
    static let withdraw = "/transactions/withdraw"
    static let history = "/transactions/history"
}
