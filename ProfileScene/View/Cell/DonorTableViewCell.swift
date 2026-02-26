//
//  DonorTableViewCell.swift
//  Sheryan
//
//  Created by Ahmed Emad on 23/02/2026.
//

import UIKit

class DonorTableViewCell: UITableViewCell {
    
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var bloodLabel: UILabel!
    @IBOutlet weak var lastDonationLabel: UILabel!
    @IBOutlet weak var contactButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        selectionStyle = .none
        backgroundColor = .clear
        
        //  Profile Image
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.layer.cornerRadius = 35
        profileImageView.clipsToBounds = true
        profileImageView.layer.borderWidth = 2
        profileImageView.layer.borderColor = UIColor.lightGray.cgColor
        
        // Name Label
        nameLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        nameLabel.textColor = .label
        nameLabel.numberOfLines = 0
        
        //  Blood Label
        bloodLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        bloodLabel.textAlignment = .center
        bloodLabel.textColor = .systemRed
        bloodLabel.backgroundColor = UIColor.systemRed.withAlphaComponent(0.1)
        bloodLabel.layer.cornerRadius = 10
        bloodLabel.clipsToBounds = true
        
        //  Last Donation Label
        lastDonationLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        lastDonationLabel.textColor = .secondaryLabel
        
        //  Contact Button
        contactButton.layer.cornerRadius = 16
        contactButton.clipsToBounds = true
        contactButton.backgroundColor = UIColor(named: "Bluebtn")
        contactButton.setTitleColor(.white, for: .normal)
        contactButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
    }
    //         Configures the cell UI using the provided Donor model
    func configure(with donor: Donor) {
        nameLabel.text = donor.name
        bloodLabel.text = " \(donor.bloodType) "
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        lastDonationLabel.text = "🩸  Last donation: \(formatter.string(from: donor.lastDonation)) "
        
        if let img = UIImage(data: donor.imageData) {
            profileImageView.image = img
        } else {
            profileImageView.image = UIImage(systemName: "person.crop.circle.fill")
            profileImageView.tintColor = .systemGray3
        }
    }
}
