//
//  LoginView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct LoginView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    
    @State private var email: String = ""
    @State private var password: String = ""
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    Text("LOG IN")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .fontDesign(.rounded)
                        .bold()
                        .padding(.bottom, 50)
                    
                    Text("Email")
                        .padding(.leading, 36)
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    TextField("Email", text: $email)
                        .padding()
                        .foregroundStyle(.white)
                        .frame(width: 360, height: 50)
                        .overlay {
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(.white.opacity(0.5))
                        }
                    
                    Text("Password")
                        .padding(.leading, 36)
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .foregroundStyle(.white)
                        .frame(width: 360, height: 50)
                        .overlay {
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(.white.opacity(0.5))
                        }
                    
                    Spacer()
                    
                    PrimaryButton(title: "Log in", action: login)
                    
                    PrimaryButton(title: "As a Guest", action: anonymousLogin)
                    
                    HStack {
                        Text("Don't have an account ? ")
                            .font(.subheadline)
                            .bold()
                            .foregroundStyle(.white)
                        
                        NavigationLink(destination: RegisterView()) {
                            Text("Sign Up")
                                .font(.subheadline)
                                .bold()
                                .foregroundStyle(.primaryButton)
                        }
                    }
                    .padding(.top)
                }
            }
            .statusBarHidden()
        }
        .environmentObject(userViewModel)
    }
    
    // MARK: - Functions
    
    private func login() {
        userViewModel.login(email: email, password: password)
    }
    
    private func anonymousLogin() {
        userViewModel.loginAnonymously()
    }
}

#Preview {
    LoginView()
        .environmentObject(UserViewModel())
}
