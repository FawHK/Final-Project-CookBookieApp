//
//  AccountView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct AccountView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    


    // MARK: - init
    
    init() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.white]
    }
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    ProfileView()
                    
                    PrimaryButton(title: "Logout", action: logout)
                }
            }
        }
    }
    
    // MARK: - Functions
    
    private func logout() {
        userViewModel.logout()
    }
}

#Preview {
    AccountView()
        .environmentObject(UserViewModel())
}
