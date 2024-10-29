//
//  CookBookieApp.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI
import Firebase
import FirebaseAuth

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
                if userViewModel.userIsLoggedIn {
                    NavigatorView()
                        .environmentObject(userViewModel)
                } else {
                    LoginView()
                        .environmentObject(userViewModel)
                }
            }
            .ignoresSafeArea()
        } 
    }
}
