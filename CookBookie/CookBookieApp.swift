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
                if userViewModel.userIsLoggedIn {
                    NaviView()
                        .environmentObject(userViewModel)
                } else {
                    LoginView()
                        .environmentObject(userViewModel)
                }
            }
        }
    }
}
