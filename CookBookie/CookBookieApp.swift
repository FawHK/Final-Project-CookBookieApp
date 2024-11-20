//
//  CookBookieApp.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI
import Firebase
import FirebaseAuth
import SDWebImage

@main
struct CookBookieApp: App {
    
    // MARK: - Properties
    
    @StateObject private var userViewModel = UserViewModel()
    @StateObject private var favouritesViewModel = FavouritesViewModel()
    @StateObject private var recipeViewModel = RecipeViewModel()
    @StateObject private var shoppingListViewModel = ShoppingListViewModel()
    
    
    // MARK: - init
    
    init() {
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        FirebaseApp.configure()
    }
    
    // MARK: - Body
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()

                WelcomeView()
                    .environmentObject(userViewModel)
                    .environmentObject(favouritesViewModel)
                    .environmentObject(recipeViewModel)
                    .environmentObject(shoppingListViewModel)
            }
        }
    }
}

//                if userViewModel.userIsLoggedIn {
//                    NaviView()
//                        .environmentObject(userViewModel)
//                        .environmentObject(favoritesViewModel)
//                        .environmentObject(recipeViewModel)
//                        .environmentObject(shoppingListViewModel)
//                } else {
//                    LoginView()
//                        .environmentObject(userViewModel)
//                }
