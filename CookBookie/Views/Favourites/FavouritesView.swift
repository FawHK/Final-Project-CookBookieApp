//
//  FavoritesView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct FavouritesView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    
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
                    if !favouritesViewModel.favourites.isEmpty {
                        ScrollView(showsIndicators: false) {
                            ForEach($favouritesViewModel.favourites) { $recipe in
                                NavigationLink {
                                    RecipeDetailsView(recipe: recipe.recipe)
                                } label: {
                                    FavouriteView(recipe: recipe.recipe, selectedRecipe: $recipe, isDeleting: $isDeleteing)
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        .safeAreaInset(edge: .bottom, spacing: 10) {
                            Color.clear.frame(height: 100)
                        }
                    } else {
                        if favouritesViewModel.errorMessage != nil {
                            ErrorView(message: favouritesViewModel.errorMessage)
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
                        .background(.clear)
                        .padding(.horizontal)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(Tab.favourites.title)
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
        }
        .tint(.primaryOrange)
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: - Functions
    
    private func deleteSelectedRecipe() {
        favouritesViewModel.deleteSelectedRecipes()
        isDeleteing = false
    }
    
    private func cancelDelete() {
        isDeleteing = false
    }
}

#Preview {
    FavouritesView()
        .environmentObject(FavouritesViewModel())
        .environmentObject(ShoppingListViewModel())
        .environmentObject(UserViewModel())
}
