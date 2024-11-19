//
//  ShoppingListView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct ShoppingListView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var userViewModel: UserViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    @State private var isDeleting: Bool = false
    @State private var showAlert: Bool = false
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    if userViewModel.user?.email == nil {
                        PlaceholderView(icon: "checklist.rtl", title: "Want to unlock this feature? Sign up for a free account and enjoy all the benefits!", foregroundStyle: .gray)
                            
                        
                        NavigationLink(destination: RegisterView()) {
                            Text("Sign Up")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 10))
                                .underline()
                                .foregroundStyle(.primaryOrange)
                                .padding(.bottom, 120)
                        }
                    } else {
                        ErrorView(message: shoppingListViewModel.errorMessage)
                            .position(x: 200, y: 200)
                        
                        if !shoppingListViewModel.lists.isEmpty {
                            ScrollView(showsIndicators: false) {
                                ForEach(shoppingListViewModel.lists) { list in
                                    NavigationLink(destination: ShoppingListDetailsView(list: list)) {
                                        HStack {
                                            Image(systemName: "list.bullet.rectangle.portrait")
                                                .padding(.leading)
                                            
                                            Text(list.title ?? "No Title")
                                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 2))
                                                .foregroundStyle(.white)
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                .lineLimit(1)
                                                .padding()
                                            
                                            if !isDeleting {
                                                Image("arrow")
                                            } else {
                                                Image(systemName: shoppingListViewModel.isListSelected(list) ? "checkmark.square.fill" : "square")
                                                    .tint(shoppingListViewModel.isListSelected(list) ? .primaryOrange : .white)
                                                    .onTapGesture {
                                                        shoppingListViewModel.toggleSelection(for: list)
                                                    }
                                            }
                                        }
                                        .padding(.trailing)
                                        .background(.secondaryBackground)
                                        .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                                        .padding(.horizontal)
                                        .onLongPressGesture(minimumDuration: 1.5) {
                                            withAnimation(.easeInOut) {
                                                isDeleting.toggle()
                                            }
                                        }
                                    }
                                }
                            }
                            .padding(.top)
                            .safeAreaInset(edge: .bottom, spacing: 10) {
                                Color.clear.frame(height: 50)
                            }
                        } else {
                            if shoppingListViewModel.errorMessage != nil {
                                ErrorView(message: shoppingListViewModel.errorMessage)
                            } else {
                                PlaceholderView(icon: "list.bullet.rectangle.portrait", title: "No Lists", foregroundStyle: .gray)
                                    .position(x: 200, y: 300)
                            }
                        }
                    }
                    if isDeleting {
                        HStack {
                            PrimaryButton(title: "Cancel", backgroundColor: .primaryOrange, action: cancelDelete)
                            
                            PrimaryButton(title: "Delete", backgroundColor: .customRed) {
                                showAlert.toggle()
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 110)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(Tab.shoppingLists.title)
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
                ToolbarItem(placement: .confirmationAction) {
                    MenuView(isDeleting: $isDeleting)
                }
            }
            .alert("Delete", isPresented: $showAlert) {
                Button(role: .destructive, action: deleteSelectedList) {
                    Text("Delete")
                }
            } message: {
                Text("Do you really want delete the selected recipe/s? Your recipe/s will be permanently deleted!")
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(.primaryOrange)
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: - Functions
    
    private func cancelDelete() {
        isDeleting = false
    }
    
    private func deleteSelectedList() {
        shoppingListViewModel.deleteSelectedList()
        isDeleting = false
    }
}

#Preview {
    ShoppingListView()
        .environmentObject(UserViewModel())
        .environmentObject(ShoppingListViewModel())
}
