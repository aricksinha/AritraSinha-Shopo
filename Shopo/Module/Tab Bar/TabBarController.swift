//
//  TabBarController.swift
//  Shopo
//
//  Created by Aritra on 20/11/24.
//

import UIKit

class TabBarController: UITabBarController {

    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        tabBar.backgroundColor = .tertiarySystemBackground
        tabBar.tintColor = .label
        tabBar.unselectedItemTintColor = .systemGray
        
        viewControllers = TabBarType.allCases.map { createNavigationController(tabBarType: $0) }
    }
}
