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
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
//                    Text("Favorites")
//                        .font(.system(size: Values.mediumTextSize))
//                        .foregroundStyle(.white)
//                        .fontDesign(.rounded)
//                        .bold()
//                        .padding(.bottom, 50)
                    
                    if !favoritesViewModel.favorites.isEmpty {
                        ScrollView(showsIndicators: false) {
                            ForEach(favoritesViewModel.favorites) { recipe in
                                NavigationLink {
                                    RecipeDetailsView(recipe: recipe.recipe)
                                } label: {
                                    FavoriteView(recipe: recipe.recipe)
                                }
                            }
                            .padding(16)
                        }
                    } else {
                        PlaceholderView(icon: "heart.slash", title: "No Favorites", foregroundStyle: .gray.opacity(0.3))
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(Tab.favorites.title)
                        .font(.system(size: 28))
                        .bold()
                        .foregroundStyle(.white)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .tint(.primaryOrange)
                    }
                }
            }
        }
    }
    
    // MARK: - Functions
    
    
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
}
