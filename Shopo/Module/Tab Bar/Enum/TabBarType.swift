//
//  TabBarType.swift
//  Shopo
//
//  Created by Aritra on 20/11/24.
//

import Foundation
import UIKit

enum TabBarType: CaseIterable {
    case home
    case search
    case cart
    case profile
    
    var title: String {
        switch self {
        case .home: return "Home"
        case .search: return "Search"
        case .cart: return "Cart"
        case .profile: return "Profile"
        }
    }
    
    var image: String {
        switch self {
        case .home: return "house"
        case .search: return "magnifyingglass"
        case .cart: return "cart"
        case .profile: return "person"
        }
    }
    
    var selectedImage: String {
        switch self {
        case .home: return "house.fill"
        case .search: return "magnifyingglass"
        case .cart: return "cart.fill"
        case .profile: return "person.fill"
        }
    }
    
    func createViewController() -> UIViewController {
        switch self {
        case .home: return HomeVC()
        case .search: return SearchVC()
        case .cart: return CartVC()
        case .profile: return ProfileVC()
        }
    }
}
