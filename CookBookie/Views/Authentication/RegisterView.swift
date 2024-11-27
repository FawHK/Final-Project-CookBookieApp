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
    @Environment(\.dismiss) private var dismiss
    
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var name: String = ""
    @State private var userName: String = ""
    @State private var navigateTo: Bool = false
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    @State private var isRegistrationSuccessful: Bool = false
    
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
                            TextFieldView(header: "Name", title: "", showMagnifier: false, magnifierAction: {}, input: $name)
                            
                            TextFieldView(header: "Email", title: "", showMagnifier: false, magnifierAction: {}, input: $email)
                            
                            TextFieldView(header: "User Name", title: "", showMagnifier: false, magnifierAction: {}, input: $userName)
                            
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
                    
                    PrimaryButton(title: "Sign Up", backgroundColor: .primaryOrange, action: register)
                    
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("SIGN UP")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
            .alert("Registration Complete", isPresented: $showAlert) {
                Button("OK") {
                    if isRegistrationSuccessful {
                        dismiss()
                    }
                }
            } message: {
                Text(alertMessage)
            }
        }
        .statusBarHidden()
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Functions
    
    private func register() {
        Task {
            userViewModel.register(email: email, password: password, name: name, userName: userName)
            try await Task.sleep(nanoseconds: 2000000000)
            
            if userViewModel.errorMessage != nil {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    userViewModel.errorMessage = nil
                }
            } else {
                alertMessage = "Your account has been created successfully!"
                isRegistrationSuccessful.toggle()
                showAlert.toggle()
            }
        }
    }
}

#Preview {
    RegisterView()
        .environmentObject(UserViewModel())
}
