//
//  MockProfileRepository.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import Foundation

final class MockProfileRepository: ProfileRepository {
    private let store: UserDefaultsProfileStore
    
    init(store: UserDefaultsProfileStore) {
        self.store = store
    }
    
    func loadProfile() async throws -> UserProfile? {
        store.load()
    }
    
    func saveName(_ name: String) async throws -> UserProfile {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 2 else { throw NSError(domain: "name", code: 1) }
        
        var profile = store.load() ?? UserProfile(id: UUID().uuidString, name: trimmed, photoData: nil)
        profile.name = trimmed
        store.save(profile)
        return profile
    }
    
    func savePhotoData(_ data: Data) async throws -> UserProfile {
        var profile = store.load() ?? UserProfile(id: UUID().uuidString, name: "", photoData: nil)
        profile.photoData = data
        store.save(profile)
        return profile
    }
    
    func reset() async {
        store.clear()
    }
}
