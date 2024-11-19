//
//  FavoritesView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct FavoritesView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    
    @State private var isDeleteing: Bool = false
    @State private var showAlert: Bool = false
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    if !favoritesViewModel.favorites.isEmpty {
                        ScrollView(showsIndicators: false) {
                            ForEach($favoritesViewModel.favorites) { $recipe in
                                NavigationLink {
                                    RecipeDetailsView(recipe: recipe.recipe)
                                } label: {
                                    FavoriteView(recipe: recipe.recipe, selectedRecipe: $recipe, isDeleting: $isDeleteing)
                                }
                            }
                            .padding(Values.minorPadding)
                        }
                        .safeAreaInset(edge: .bottom, spacing: 10) {
                            Color.clear.frame(height: 50)
                        }
                    } else {
                        if favoritesViewModel.errorMessage != nil {
                            ErrorView(message: favoritesViewModel.errorMessage)
                                .position(x: 200, y: 350)
                        } else {
                            PlaceholderView(icon: "heart.slash", title: "No Favorites", foregroundStyle: .gray)
                                .position(x: 200, y: 300)
                        }
                    }
                    
                    if isDeleteing {
                        HStack {
                            PrimaryButton(title: "Cancel", backgroundColor: .primaryOrange, action: cancelDelete)
                                .padding(.bottom, 110)
                            PrimaryButton(title: "Delete", backgroundColor: .customRed) {
                                showAlert.toggle()
                            }
                            .padding(.bottom, 110)
                        }
                        
                        .padding(.horizontal)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(Tab.favorites.title)
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
                ToolbarItem(placement: .confirmationAction) {
                    MenuView(isDeleting: $isDeleteing)
                }
                
            }
            .alert("Delete", isPresented: $showAlert) {
                Button(role: .destructive, action: deleteSelectedRecipe) {
                    Text("Delete")
                }
            } message: {
                Text("Do you really want delete the selected recipe/s? Your recipe/s will be permanently deleted!")
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
        }
        .tint(.primaryOrange)
    }
    
    // MARK: - Functions
    
    private func deleteSelectedRecipe() {
        favoritesViewModel.deleteSelectedRecipes()
        isDeleteing = false
    }
    
    private func cancelDelete() {
        isDeleteing = false
    }
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
        .environmentObject(ShoppingListViewModel())
        .environmentObject(UserViewModel())
}
