//
//  Tab.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import Foundation
import SwiftUI


enum Tab: String, Identifiable, CaseIterable {
    case home, favourites, shoppingLists, account
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .home: "Home"
        case .favourites: "Favourites"
        case .shoppingLists: "Shopping Lists"
        case .account: "Account"
        }
    }
    
    var icon: String {
        switch self {
        case .home: "Home"
        case .favourites: "Heart"
        case .shoppingLists: "Shopping"
        case .account: "Account"
        }
    }
    
//    var view: some View {
//        Group {
//            switch self {
//            case .home: HomeView()
//            case .favorites: FavoritesView()
//            case .shoppingLists: ShoppingListView()
//            case .account: AccountView()
//            }
//        }
//    }
}
