//
//  BankSavingAppApp.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI
import SwiftData

@main
struct BankSavingAppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                SplashView()
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
