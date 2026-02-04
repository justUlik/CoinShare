//
//  PrimaryCapsuleButton.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//


import SwiftUI

struct PrimaryCapsuleButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.white)
                .clipShape(Capsule())
        }
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1.0 : 0.35)
        .padding(.horizontal, 20)
    }
}