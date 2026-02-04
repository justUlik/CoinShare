//
//  AvatarView.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//


import SwiftUI

struct AvatarView: View {
    let letter: String
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(Color(red: 0.95, green: 0.25, blue: 0.45))
            Text(letter.uppercased())
                .font(.system(size: size * 0.42, weight: .bold))
                .foregroundStyle(.black)
        }
        .frame(width: size, height: size)
    }
}
