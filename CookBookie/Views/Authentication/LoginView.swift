//
//  LoginView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct LoginView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var userViewModel: UserViewModel
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecured: Bool = true
    
    @FocusState private var isEditing: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    GeometryReader { _ in
                        VStack {
                            TextFieldView(header: "Email", title: "", showMagnifier: false, magnifierAction: {}, input: $email)
                            
                            SecureFieldView(header: "Password", title: "", input: $password)
                            
                            if let errorMessage = userViewModel.errorMessage {
                                Text(errorMessage)
                                    .padding(.leading, Values.minorPadding * 2)
                                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 2))
                                    .foregroundStyle(.red)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    PrimaryButton(title: "Log in", backgroundColor: .primaryOrange, action: login)
                    
                    PrimaryButton(title: "As a Guest", backgroundColor: .primaryOrange, action: anonymousLogin)
                    
                    HStack {
                        Text("Don't have an account ? ")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 2))
                            .foregroundStyle(.white)
                        
                        NavigationLink(destination: RegisterView()) {
                            Text("Sign Up")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 2))
                                .foregroundStyle(.primaryOrange)
                        }
                    }
                    .padding(.top)
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("LOG IN")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .tint(.primaryOrange)
        .statusBarHidden()
        .environmentObject(userViewModel)
    }
    
    // MARK: - Functions
    
    private func login() {
        userViewModel.login(email: email, password: password)
        favouritesViewModel.fetchFavorites()
        shoppingListViewModel.fetchLists()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            userViewModel.errorMessage = nil
        }
    }
    
    private func anonymousLogin() {
        userViewModel.loginAnonymously()
    }
}

#Preview {
    LoginView()
        .environmentObject(UserViewModel())
        .environmentObject(FavouritesViewModel())
        .environmentObject(ShoppingListViewModel())
}
