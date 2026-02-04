//
//  TopPillHeader.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//


import SwiftUI

struct TopPillHeader: View {
    enum Style {
        case center(title: String)
        case fillArea(title: String, trailing: AnyView)
    }

    let style: Style

    private let titleColor = Color(red: 10/255, green: 9/255, blue: 3/255)

    var body: some View {
        GeometryReader { geo in
            let pillHeight = geo.size.height * 0.20
            let safeTop = geo.safeAreaInsets.top
            let contentTopPadding: CGFloat = 0

            ZStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: pillHeight)
                    .ignoresSafeArea(edges: .top)

                headerContent
                    .padding(.horizontal, 16)
                    .frame(height: max(0, pillHeight - safeTop), alignment: .center)
                    .padding(.top, safeTop + contentTopPadding)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .frame(height: UIScreen.main.bounds.height * 0.20)
    }

    @ViewBuilder
    private var headerContent: some View {
        switch style {
        case .center(let title):
            Text(title)
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(titleColor)
                .frame(maxWidth: .infinity, alignment: .center)

        case .fillArea(let title, let trailing):
            HStack {
                Text(title)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(titleColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .lineLimit(1)

                trailing
            }
        }
    }
}
