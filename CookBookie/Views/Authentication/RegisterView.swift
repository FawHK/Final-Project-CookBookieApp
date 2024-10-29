//
//  RegisterView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct RegisterView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var name: String = ""
    
    
    
    // MARK: - Body
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    Text("SIGN UP")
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
                    
                    Text("Name")
                        .padding(.leading, 36)
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    TextField("Name", text: $name)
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
                    
                    PrimaryButton(title: "Sign Up", action: register)
                }
            }
            .statusBarHidden()
        }
        .environmentObject(userViewModel)
    }
    
    // MARK: - Functions
    
    private func register() {
        userViewModel.register(email: email, password: password, name: name)
    }
}

#Preview {
    RegisterView()
        .environmentObject(UserViewModel())
}
