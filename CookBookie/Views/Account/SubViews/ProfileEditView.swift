//
//  ProfileEditView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 01.11.24.
//

import SwiftUI

struct ProfileEditView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    
    @State private var name: String = ""
    @State private var userName: String = ""
    @State private var isActive: Bool = false
    
    @Binding var showSheet: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    TextFieldView(header: "Name", title: "", showMagnifier: false, magnifierAction: {}, input: $name)
                    
                    TextFieldView(header: "User Name", title: "", showMagnifier: false, magnifierAction: {}, input: $userName)
                    
                    Spacer()
                    
                    PrimaryButton(title: "Save", backgroundColor: .primaryOrange, action: editProfile)
                    
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button {
                            showSheet.toggle()
                        } label: {
                            Image(systemName: "xmark.circle")
                                .tint(.red)
                        }
                    }
                    ToolbarItem(placement: .principal) {
                        Text("Edit Profile")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                            .foregroundStyle(.white)
                    }
                }
                .onAppear {
                    name = userViewModel.user?.name ?? ""
                    userName = userViewModel.user?.userName ?? ""
                }
            }
        }
    }
    
    // MARK: - Functions
    
    private func editProfile() {
        userViewModel.editUserDetails(withId: userViewModel.user?.id ?? "", name: name, userName: userName)
        showSheet.toggle()
    }
}

#Preview {
    ProfileEditView(showSheet: .constant(true))
        .environmentObject(UserViewModel())
}
