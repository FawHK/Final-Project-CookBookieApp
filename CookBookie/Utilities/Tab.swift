//
//  Tab.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import Foundation


enum Tab: String, Identifiable {
    case home, favorites, shoppingLists, account
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .home: "Home"
        case .favorites: "Favorites"
        case .shoppingLists: "Shopping Lists"
        case .account: "Account"
        }
    }
    
    var icon: String {
        switch self {
        case .home: "house.fill"
        case .favorites: "heart.fill"
        case .shoppingLists: "list.bullet.rectangle.fill"
        case .account: "person.fill"
        }
    }
}
