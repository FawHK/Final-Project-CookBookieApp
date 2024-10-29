//
//  NavigatorView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct NavigatorView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    
    
    
    // MARK: - Body
    
    var body: some View {
    
            TabView {
                HomeView()
                    .tabItem {
                        Label(Tab.home.title, systemImage: Tab.home.icon)
                    }
                FavoritesView()
                
                    .tabItem {
                        Label(Tab.favorites.title, systemImage: Tab.favorites.icon)
                    }
                
                ShoppingListView()
                    .tabItem {
                        Label(Tab.shoppingLists.title, systemImage: Tab.shoppingLists.icon)
                    }
                
                AccountView()
                    .tabItem {
                        Label(Tab.account.title, systemImage: Tab.account.icon)
                    }
                    .environmentObject(userViewModel)
            }
            .environmentObject(userViewModel)
    }
}

#Preview {
    NavigatorView()
        .environmentObject(UserViewModel())
}
