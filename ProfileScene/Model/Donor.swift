//
//  Donor.swift
//  Blood Donor
//
//  Created by Ahmed Emad on 17/02/2026.
//

import Foundation
import UIKit

struct Donor: Codable {
    let name: String
    let bloodType: String
    let phone: String
    let lastDonation: Date
    let imageData: Data
}
