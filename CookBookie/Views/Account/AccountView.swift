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
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    @State private var logOutAlert: Bool = false
    @State private var selectedSetting: Settings?
    @State private var deleteAlert: Bool = false
    
    private var specificSettings: [Settings] {
        if let email = userViewModel.user?.email, !email.isEmpty {
            return [.appLanguage, .privacyPolicy, .contactUs, .logOut, .deleteAccount]
        } else {
            return [.appLanguage, .privacyPolicy, .contactUs, .reset]
        }
    }
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    ProfileView()
                        .padding(.bottom, Values.minorPadding + 4)
                    
                    ForEach(specificSettings) { setting in
                        HStack {
                            Image(setting.icon)
                                .resizable()
                                .frame(width: 24, height: 24)
                                .colorMultiply(setting == .deleteAccount ? .customRed : .primaryOrange)
                                .padding(.trailing)
                            
                            Text(setting.title)
                                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 6))
                                .foregroundStyle(setting == .deleteAccount ? .customRed : .white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Image("arrow")
                                .padding(.trailing, -2)
                                .colorMultiply(setting == .deleteAccount ? .customRed : .white)
                                .frame(alignment: .trailing)
                            
                        }
                        .padding()
                        .frame(height: 60)
                        .background(.secondaryBackground)
                        .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                        .onTapGesture {
                            selectedSetting = setting
                            logOutAlert = (setting == .logOut)
                            deleteAlert = (setting == .deleteAccount) || (setting == .reset)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(Tab.account.title)
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
            .alert("Logging Out ?", isPresented: $logOutAlert) {
                Button(role: .destructive, action: logOut) {
                    Text("Yes")
                }
            } message: {
                Text("Are you sure you want to log out ?")
            }
            .alert(selectedSetting == .reset ? "Reset App" : "Account Delete!", isPresented: $deleteAlert) {
                Button(role: .destructive, action: deleteAccount) {
                    Text(selectedSetting == .reset ? "Reset" : "Delete")
                }
            } message: {
                Text(selectedSetting == .reset ? "Are you sure you want to reset the App, all data will be lost?!" : "Are you sure you want to delete your Account, all data will be lost?!")
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
        }
    }
    
    // MARK: - Functions
    
    private func logOut() {
        userViewModel.logout()
        print("your are logged out")
        favouritesViewModel.clearData()
        shoppingListViewModel.clearData()
    }
    
    private func deleteAccount() {
        favouritesViewModel.deleteAllFavs()
        shoppingListViewModel.deleteAllLists()
        if let userId = userViewModel.user?.id {
            userViewModel.deleteUser(with: userId)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                userViewModel.errorMessage = nil
            }
        }
        print("User deleted" )
    }
}

#Preview {
    AccountView()
        .environmentObject(UserViewModel())
        .environmentObject(FavouritesViewModel())
        .environmentObject(ShoppingListViewModel())
}
