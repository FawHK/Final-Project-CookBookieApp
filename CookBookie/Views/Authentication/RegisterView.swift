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
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                        .fontDesign(.rounded)
                        .bold()
                        .padding(.bottom, 50)
                    
                    TextFieldView(header: "Name", title: "Name", input: $name)
                    
                    TextFieldView(header: "Email", title: "Email", input: $email)
                    
                    TextFieldView(header: "User Name", title: "User Name", input: $userName)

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
                                .stroke(isEditing ? .primaryOrange : .white.opacity(0.5))
                        }
                        .focused($isEditing)
                    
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
