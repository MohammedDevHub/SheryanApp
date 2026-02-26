//
//  ProfileViewController.swift
//  Sheryan
//
//  Created by Ahmed Emad on 23/02/2026.
//

import UIKit

class ProfileViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    
    @IBOutlet weak var tableView: UITableView!
    
    var donors: [Donor] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 140
        tableView.separatorStyle = .none
        tableView.backgroundColor = .systemGroupedBackground
        tableView.rowHeight = UIScreen.main.bounds.height
        tableView.isScrollEnabled = false
        
        tableView.register(UINib(nibName: "DonorTableViewCell", bundle: nil),
                           forCellReuseIdentifier: "DonorTableViewCell")
        
        donors = StorageManager.shared.load()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return donors.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "DonorTableViewCell",
            for: indexPath
        ) as? DonorTableViewCell else {
            return UITableViewCell()
        }
        
        let donor = donors[indexPath.row]
        
        // Name
        cell.nameLabel.text = donor.name
        cell.nameLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        // Blood Type
        cell.bloodLabel.text = " \(donor.bloodType) "
        cell.bloodLabel.backgroundColor = UIColor.systemRed.withAlphaComponent(0.15)
        cell.bloodLabel.textColor = .systemRed
        cell.bloodLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        cell.bloodLabel.layer.cornerRadius = 8
        cell.bloodLabel.clipsToBounds = true
        
        // Last Donation
        cell.lastDonationLabel.text = "🩸 \(format(date: donor.lastDonation))"
        cell.lastDonationLabel.font = UIFont.systemFont(ofSize: 14)
        cell.lastDonationLabel.textColor = .darkGray
        
        // User Image
        if let img = UIImage(data: donor.imageData) {
            cell.profileImageView.image = img
        }
        cell.profileImageView.layer.cornerRadius = cell.profileImageView.frame.width / 2
        cell.profileImageView.clipsToBounds = true
        
        // Card design
        cell.contentView.backgroundColor = .white
        cell.contentView.layer.cornerRadius = 16
        cell.contentView.layer.masksToBounds = true
        
        // Shadow for card
        cell.layer.shadowColor = UIColor.black.cgColor
        cell.layer.shadowOpacity = 0.08
        cell.layer.shadowOffset = CGSize(width: 0, height: 4)
        cell.layer.shadowRadius = 8
        cell.layer.masksToBounds = false
        
        cell.selectionStyle = .none
        
        return cell
    }
    
    // Reusable DateFormatter to avoid recreating instance every time
    private static let mediumDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()
    
    // Formats a Date object into a readable string representation.
    func format(date: Date) -> String {
        
        // Use the shared DateFormatter instance for better performance
        return Self.mediumDateFormatter.string(from: date)
    }
}


