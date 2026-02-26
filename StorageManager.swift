//
//  StorageManager.swift
//  Blood Donor
//
//  Created by Ahmed Emad on 17/02/2026.
//

import Foundation

class StorageManager {
    static let shared = StorageManager()
    
    private let key = "donors"
    
    func save(donor: Donor) {
        var donors = load()
        donors.append(donor)
        if let encoded = try? JSONEncoder().encode(donors) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    func load() -> [Donor] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([Donor].self, from: data) else {
            return []
        }
        return decoded
    }
    
}
