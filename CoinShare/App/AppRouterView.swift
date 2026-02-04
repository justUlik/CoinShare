//
//  AppRouterView.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import SwiftUI

struct AppRouterView: View {
    @EnvironmentObject var appState: AppState
    let deps: Dependencies

    var body: some View {
        Group {
            if appState.hasName {
                GroupsListView()
            } else {
                OnboardingView(deps: deps)
            }
        }
    }
}
