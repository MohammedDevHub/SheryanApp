//
//  DonorManager.swift
//  Blood Donor
//
//  Created by Ahmed Emad on 17/02/2026.
//

import Foundation


class DonorManager {

    static let shared = DonorManager()

    private init() {}

    var donors: [Donor] = []

    func addDonor(_ donor: Donor) {
        donors.append(donor)
    }
}

