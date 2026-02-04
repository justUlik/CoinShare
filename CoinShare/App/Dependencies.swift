//
//  Dependencies.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import Foundation

struct Dependencies {
    let profileRepo: ProfileRepository
    
    static func makeMock() -> Dependencies {
        let store = UserDefaultsProfileStore()
        return Dependencies(profileRepo: MockProfileRepository(store: store))
    }
}
