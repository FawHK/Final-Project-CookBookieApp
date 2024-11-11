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
                    GeometryReader { _ in
                        VStack {
                            TextFieldView(header: "Name", title: "Name", input: $name)
                            
                            TextFieldView(header: "Email", title: "Email", input: $email)
                            
                            TextFieldView(header: "User Name", title: "User Name", input: $userName)
                            
                            SecureFieldView(header: "Password", title: "Password", input: $password)
                        }
                    }
                    
                    Spacer()
                    
                    PrimaryButton(title: "Sign Up", backgroundColor: .primaryOrange, action: register)
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("SIGN UP")
                        .font(.system(size: 28))
                        .bold()
                        .foregroundStyle(.white)
                }
            }
        }
        .statusBarHidden()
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
