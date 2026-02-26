//
//  MainTabBarController.swift
//  Sheryan
//
//  Created by Ahmed Emad on 19/02/2026.
//

import UIKit

class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
    }
    
    private func setupTabBar() {
        // Profile
        let homeVC = UINavigationController(rootViewController: ProfileViewController())
        homeVC.tabBarItem = UITabBarItem(title: "Profile",
                                         image: UIImage(systemName: "person.fill"),
                                         tag: 1)
        // Home
        let generalVC = UINavigationController(rootViewController: GeneralViewController())
        generalVC.tabBarItem = UITabBarItem(title: "Home",
                                            image: UIImage(systemName: "house.fill"),
                                            tag: 0)
        
        // Map
        let mapVC = UINavigationController(rootViewController: MapViewController())
        mapVC.tabBarItem = UITabBarItem(title: "Map",
                                        image: UIImage(systemName: "map.fill"),
                                        tag: 2)
        
        viewControllers = [generalVC, homeVC, mapVC]
        
        // Tab bar appearance
        tabBar.tintColor = .darkRed
        tabBar.backgroundColor = .systemBackground
    }
}
