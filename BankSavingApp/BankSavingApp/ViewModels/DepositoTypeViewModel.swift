//
//  DepositoTypeViewModel.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 16/12/25.
//

import Foundation

@MainActor
class DepositoTypeViewModel: ObservableObject {

    @Published var depositoTypes: [DepositoType] = []
    @Published var errorMessage: String?

    func fetchDepositoTypes() async {
        do {
            depositoTypes = try await APIClient.shared.fetchDepositoTypes()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func create(name: String, yearlyReturn: Double) async {
        do {
            let req = DepositoTypeCreateRequest(
                name: name,
                yearlyReturn: yearlyReturn
            )
            _ = try await APIClient.shared.createDepositoType(req)
            await fetchDepositoTypes()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func update(_ deposito: DepositoType) async {
        do {
            let _: DepositoType = try await APIClient.shared.put(
                path: "/deposito-types/\(deposito.id)",
                body: deposito
            )
            await fetchDepositoTypes()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func delete(id: Int) async {
        APIClient.shared.delete(
            path: "/deposito-types/\(id)"
        ) { (result: Result<Void, Error>) in
            switch result {
            case .success:
                Task {
                    await self.fetchDepositoTypes()
                }
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
