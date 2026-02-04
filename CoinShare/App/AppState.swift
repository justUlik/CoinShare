//
//  AppState.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import SwiftUI

@MainActor
final class AppState: ObservableObject {
    @Published var profile: UserProfile? = nil

    var hasName: Bool {
        let name = profile?.name.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return !name.isEmpty
    }
}
