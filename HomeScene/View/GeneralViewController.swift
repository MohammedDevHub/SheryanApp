//
//  GeneralViewController.swift
//  Sheryan
//
//  Created by Ahmed Emad on 21/02/2026.
//

import UIKit
import AVKit
import AVFoundation


class GeneralViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    
    @IBOutlet weak var tableViewHome: UITableView!
    
    //  Properties
    var player: AVPlayer!
    var playerLayer: AVPlayerLayer!
    var isMuted = true
    
    // List of resources (title, URL)
    let pages = [
        (
            "WHO - Blood Transfusion",
            "https://www.who.int/health-topics/blood-transfusion"
        ),
        (
            "WHO - Blood Safety",
            "https://www.who.int/teams/health-product-and-policy-standards/standards-and-specifications/blood-products"
        ),
        (
            "Wikipedia - Blood Donation",
            "https://en.wikipedia.org/wiki/Blood_donation"
        ),
        (
            "ALARABIA - Benefits Of Donation",
            "https://www.alarabiya.net/medicine-and-health/2025/06/18/%D8%A7%D9%84%D8%B5%D8%AD%D8%A9-%D8%A7%D9%84%D8%B9%D8%A7%D9%84%D9%85%D9%8A%D8%A9-%D9%87%D8%B0%D9%87-%D8%A7%D9%87%D9%85%D9%8A%D8%A9-%D8%A7%D9%84%D8%AA%D8%A8%D8%B1%D8%B9-%D8%A8%D8%A7%D9%84%D8%AF%D9%85-%D8%A8%D8%A7%D9%86%D8%AA%D8%B8%D8%A7%D9%85"
        )
    ]
    
    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Configure table view
        tableViewHome.delegate = self
        tableViewHome.dataSource = self
        tableViewHome.separatorStyle = .none
        tableViewHome.backgroundColor = .systemGroupedBackground
        
        // Setup and start video
        setupVideo()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // Pause and mute video when leaving the screen
        player?.pause()
        player?.isMuted = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // Resume video playback when returning to the screen
        player?.isMuted = false
        player?.play()
    }
    
    // Video Setup
    
    func setupVideo() {
        
        // Ensure the video file exists in the main bundle
        guard let path = Bundle.main.path(forResource: "bloodDonation", ofType: "mp4") else {
            print("Video file not found")
            return
        }
        
        let url = URL(fileURLWithPath: path)
        player = AVPlayer(url: url)
        
        // Create and configure the video layer
        playerLayer = AVPlayerLayer(player: player)
        
        playerLayer.frame = CGRect(
            x: 25,
            y: 580,
            width: view.frame.width - 40,
            height: 200
        )
        
        playerLayer.cornerRadius = 12
        playerLayer.masksToBounds = true
        
        // Add video layer to the view hierarchy
        view.layer.addSublayer(playerLayer)
        
        // Start playback
        player.play()
        
        // Observe video completion to enable looping
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(loopVideo),
            name: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem
        )
    }
    
    // Loops the video when playback reaches the end
    @objc func loopVideo() {
        player.seek(to: CMTime.zero)
        player.play()
    }
    
    // UITableViewDataSource
    
    // Returns the number of rows in the table view
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return pages.count
    }
    
    // Returns the height for each table view row
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
    //Configures and returns a table view cell
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let identifier = "HomeCardCell"
        
        var cell = tableView.dequeueReusableCell(withIdentifier: identifier)
        
        if cell == nil {
            cell = UITableViewCell(
                style: .subtitle,
                reuseIdentifier: identifier
            )
        }
        
        let page = pages[indexPath.row]
        
        // Configure title
        cell?.textLabel?.text = page.0
        cell?.textLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        
        // Configure subtitle
        cell?.detailTextLabel?.text = "Tap to read more"
        cell?.detailTextLabel?.textColor = .systemGray
        cell?.detailTextLabel?.font = UIFont.systemFont(ofSize: 14)
        
        // Configure icon
        cell?.imageView?.image = UIImage(systemName: "heart.text.square.fill")
        cell?.imageView?.tintColor = .systemRed
        
        // Selection & accessory configuration
        cell?.selectionStyle = .none
        cell?.accessoryType = .disclosureIndicator
        
        // Card-style appearance
        cell?.backgroundColor = .clear
        cell?.contentView.backgroundColor = .white
        cell?.contentView.layer.cornerRadius = 16
        cell?.contentView.layer.masksToBounds = true
        
        // Shadow styling
        cell?.layer.shadowColor = UIColor.black.cgColor
        cell?.layer.shadowOpacity = 0.08
        cell?.layer.shadowOffset = CGSize(width: 0, height: 4)
        cell?.layer.shadowRadius = 8
        cell?.layer.masksToBounds = false
        
        return cell!
    }
    
    // UITableViewDelegate
    
    // Handles row selection and navigates to WebViewController
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        
        // Mute video before navigating
        player.isMuted = true
        
        let webVC = WebViewController(
            nibName: "WebViewController",
            bundle: nil
        )
        
        webVC.urlString = pages[indexPath.row].1
        
        navigationController?.pushViewController(webVC, animated: true)
    }
}
