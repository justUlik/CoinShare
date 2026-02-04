//
//  GroupsListView.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import SwiftUI

struct GroupsListView: View {
    @EnvironmentObject var appState: AppState

    private var profileLetter: String {
        appState.profile?.name.first.map { String($0) } ?? "?"
    }

    // Цвет фона экрана #0A0903
    private let bgColor = Color(red: 10.0/255.0, green: 9.0/255.0, blue: 3.0/255.0)

    // Цвет карточки "Создать группу" #1B1B1B
    private let cardColor = Color(red: 27.0/255.0, green: 27.0/255.0, blue: 27.0/255.0)

    var body: some View {
        GeometryReader { geo in
            let pillHeight = geo.size.height * 0.20

            ZStack(alignment: .top) {
                bgColor.ignoresSafeArea()

                
                VStack(spacing: 0) {
                    
                    Spacer().frame(height: pillHeight)

                    
                    VStack(alignment: .leading, spacing: 12) {
                        createGroupCard
                            .padding(.top, 16)
                            .padding(.horizontal, 16)

                        Spacer()
                    }
                }

                
                topPill(height: pillHeight, safeTop: geo.safeAreaInsets.top)
            }
        }
    }

    
    @ViewBuilder
    private func topPill(height: CGFloat, safeTop: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 40, style: .continuous)
                .fill(Color.white)
                .frame(maxWidth: .infinity)
                .frame(height: height)
                .ignoresSafeArea(edges: .top)

            VStack(spacing: 0) {
                Spacer().frame(height: safeTop)

                
                .padding(.horizontal, 16)
                .frame(height: max(0, height - safeTop), alignment: .center)
            }
            .frame(height: height, alignment: .top)
        }
        .frame(height: height)
    }

    
    private var createGroupCard: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.9))
                Image(systemName: "plus")
                    .foregroundStyle(.black)
                    .font(.system(size: 18, weight: .bold))
            }
            .frame(width: 48, height: 48)

            Text("Создать группу")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)

            Spacer()
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 24)
        .background(cardColor)
        .clipShape(RoundedRectangle(cornerRadius: 40, style: .continuous)) 
    }

}
