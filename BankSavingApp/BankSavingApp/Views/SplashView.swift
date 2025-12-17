//
//  SplashView.swift
//  BankSavingApp
//
//  Created by Monica Vania Stephanie Santoso on 15/12/25.
//

import SwiftUI

struct SplashView: View {

    @State private var isActive = false

    var body: some View {
        if isActive {
            HomeView()
        } else {
            VStack(spacing: 20) {
                Text("Bank Saving System")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Manage your finance smarter & safer")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                ProgressView()
                    .scaleEffect(1.5)

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground))
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    isActive = true
                }
            }
        }
    }
}

