//
//  NavigatorView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

// import SwiftUI
//
//
// struct NavigatorView: View {
//
//    // MARK: - Properties
//    
//    @EnvironmentObject private var userViewModel: UserViewModel
//    //    @StateObject private var randomRecipeViewModel = RandomRecipeViewModel()
//    
//    // MARK: - init
//    
//    init() {
//        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.white]
//        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.white]
//        UITabBar.appearance().backgroundColor = .clear
//        UITabBar.appearance().unselectedItemTintColor = UIColor.lightGray
//    }
//    
//    
//    // MARK: - Body
//    
//    var body: some View {
//        
//        ZStack(alignment: .bottom) {
//            TabView {
//                HomeView()
//                    .tabItem {
//                        Label(Tab.home.title, systemImage: Tab.home.icon)
//                    }
//                //                    .environmentObject(randomRecipeViewModel)
//                    .environmentObject(userViewModel)
//                FavoritesView()
//                
//                    .tabItem {
//                        Label(Tab.favorites.title, systemImage: Tab.favorites.icon)
//                            .colorMultiply(.white)
//                    }
//                ShoppingListView()
//                    .tabItem {
//                        Label(Tab.shoppingLists.title, systemImage: Tab.shoppingLists.icon)
//                    }
//                
//                AccountView()
//                    .tabItem {
//                        Label(Tab.account.title, systemImage: Tab.account.icon)
//                    }
//                    .environmentObject(userViewModel)
//            }
//          
//            RoundedRectangle(cornerRadius: 20)
//                .fill(.secondaryBackground.opacity(0.6))
//                .frame(maxWidth: .infinity, maxHeight: 100)
//                .shadow(radius: 5)
//                .allowsHitTesting(false)
//        }
//        .edgesIgnoringSafeArea(.bottom)
//        .tint(.primaryOrange)
//        //            .environmentObject(userViewModel)
//    }
// }
//
// #Preview {
//    NavigatorView()
//        .environmentObject(UserViewModel())
// }
