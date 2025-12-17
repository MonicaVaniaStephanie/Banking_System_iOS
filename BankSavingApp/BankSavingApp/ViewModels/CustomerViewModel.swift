//
//  CustomerViewModel.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import Foundation

@MainActor
class CustomerViewModel: ObservableObject {

    @Published var customers: [Customer] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchCustomers() {
        Task {
            do {
                customers = try await APIClient.shared.get(
                path: "/customers",
                response: [Customer].self
                )
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
    
    func createCustomer(name: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let req = CreateCustomerRequest(name: name)
            let customer: Customer = try await APIClient.shared.post(
                path: "/customers",
                body: req
            )
            customers.append(customer)

        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
    
    func updateCustomer(_ customer: Customer) async {
        do {
            _ = try await APIClient.shared.put(
                path: "/customers/\(customer.id)",
                body: customer
            ) as Customer

            await fetchCustomers()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    
    func deleteCustomer(id: Int) {
            APIClient.shared.delete(path: "/customers/\(id)") { (result: Result<Void, Error>) in
                switch result {
                case .success:
                    self.fetchCustomers()

                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
}
