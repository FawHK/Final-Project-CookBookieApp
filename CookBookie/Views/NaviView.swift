//
//  NaviView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 01.11.24.
//

import SwiftUI

struct NaviView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var userViewModel: UserViewModel
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    @EnvironmentObject private var randomRecipeViewModel: RecipeViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    @State private var selectedTab: Int = 0
    @State private var isTabBarHidden: Bool = false
    
    
    
    // MARK: - Init
    
    init() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.white]
        UINavigationBar.appearance().barTintColor = .primaryBackground
        UITabBar.appearance().backgroundColor = .clear
        UITabBar.appearance().unselectedItemTintColor = UIColor.lightGray
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 0: HomeView()
                case 1: FavoritesView()
                case 2: ShoppingListView()
                case 3: AccountView()
                default: HomeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .environmentObject(userViewModel)
            .environmentObject(favoritesViewModel)
            .environmentObject(randomRecipeViewModel)
            .environmentObject(shoppingListViewModel)
            .environment(\.isTabBarHidden, $isTabBarHidden)
            
            
            if !isTabBarHidden {
                HStack {
                    TabBarView(icon: Tab.home.icon, title: Tab.home.title, isSelected: selectedTab == 0) {
                        selectedTab = 0
                    }
                    
                    Spacer()
                    
                    TabBarView(icon: Tab.favorites.icon, title: Tab.favorites.title, isSelected: selectedTab == 1) {
                        selectedTab = 1
                    }
                    
                    Spacer()
                    
                    TabBarView(icon: Tab.shoppingLists.icon, title: Tab.shoppingLists.title, isSelected: selectedTab == 2) {
                        selectedTab = 2
                    }
                    
                    Spacer()
                    
                    TabBarView(icon: Tab.account.icon, title: Tab.account.title, isSelected: selectedTab == 3) {
                        selectedTab = 3
                    }
                }
                .padding(.bottom, Values.middlePadding + 6)
                .padding(.horizontal, Values.middlePadding + 6)
                .background(
                    RoundedRectangle(cornerRadius: Values.minorPadding)
                        .fill(.secondaryBackground)
                        .frame(height: 120)
                        .shadow(radius: Values.cornerRadius - 6)
                )
                .transition(.move(edge: .bottom))
                .animation(.smooth(duration: 0.2), value: isTabBarHidden)
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .onAppear {
            if userViewModel.user != nil {
                favoritesViewModel.fetchFavorites()
                shoppingListViewModel.fetchLists()
            } else {
                favoritesViewModel.clearData()
                shoppingListViewModel.clearData()
            }
        }
    }
}

#Preview {
    NaviView()
        .environmentObject(UserViewModel())
        .environmentObject(FavoritesViewModel())
        .environmentObject(RecipeViewModel())
        .environmentObject(ShoppingListViewModel())
}
