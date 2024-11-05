//
//  RegisterView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct RegisterView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var userViewModel: UserViewModel
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var name: String = ""
    @State private var userName: String = ""
    
    @FocusState private var isEditing: Bool
    
    
    // MARK: - Body
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    Text("SIGN UP")
                        .font(.system(size: Values.mediumTextSize))
                        .foregroundStyle(.white)
                        .fontDesign(.rounded)
                        .bold()
                        .padding(.bottom, 50)
                    
                    TextFieldView(header: "Name", title: "Name", input: $name)
                    
                    TextFieldView(header: "Email", title: "Email", input: $email)
                    
                    TextFieldView(header: "User Name", title: "User Name", input: $userName)
                    
                    SecureFieldView(header: "Password", title: "Password", input: $password)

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
        userViewModel.register(email: email, password: password, name: name, userName: userName)
    }
}

#Preview {
    RegisterView()
        .environmentObject(UserViewModel())
}
