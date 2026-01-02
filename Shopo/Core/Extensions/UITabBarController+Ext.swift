//
//  UITabBarController+Ext.swift
//  Shopo
//
//  Created by Aritra on 20/11/24.
//

import UIKit.UITabBarController

extension UITabBarController {
    func createNavigationController(tabBarType: TabBarType) -> UINavigationController {
        let viewController = tabBarType.createViewController()
        viewController.tabBarItem = UITabBarItem(title: tabBarType.title,
                                                 image: UIImage(systemName: tabBarType.image),
                                                 selectedImage: UIImage(systemName: tabBarType.selectedImage))
        return UINavigationController(rootViewController: viewController)
    }
}
