//
//  UserDefaultsProfileStore.swift.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import Foundation

final class UserDefaultsProfileStore {
    private let key = "coinshare.profile.v1"
    private let defaults = UserDefaults.standard
    
    func load() -> UserProfile? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(UserProfile.self, from: data)
    }
    
    func save(_ profile: UserProfile) {
        if let data = try? JSONEncoder().encode(profile) {
            defaults.set(data, forKey: key)
        }
    }
    
    func clear() {
        defaults.removeObject(forKey: key)
    }
}
