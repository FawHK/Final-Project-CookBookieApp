//
//  RecipeListView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import SwiftUI

struct RecipeListView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var randomRecipeViewModel: RandomRecipeViewModel
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    
    //    @State private var randomRecipes: [Recipe] = []
    
    @State private var showNavigationBar: Bool = true
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    ScrollView(showsIndicators: false) {
                        ForEach(randomRecipeViewModel.randomRecipes) { recipe in
                            VStack {
                                Text("More Details")
                                    .font(.caption)
                                    .foregroundStyle(.primaryOrange)
                                    .padding(.horizontal, Values.middlePadding + 4)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                
                                NavigationLink(destination: RecipeDetailsView(recipe: recipe)) {
                                    CardView(image: recipe.image ?? "", text: recipe.title)
                                }
                            }
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Recipes")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
            //            .task {
            //                fetchRecipesFromJSON()
            //            }
        }
        .tint(.primaryOrange)
    }
    
    // MARK: - Functions
    
    //    func fetchRecipesFromJSON() {
    //        guard let path = Bundle.main.path(forResource: "RecipeJSON", ofType: "json") else {
    //            print("File doesn't exist")
    //            return
    //        }
    //        do {
    //            let data = try Data(contentsOf: URL(filePath: path))
    //            let recipes = try JSONDecoder().decode(RecipeResponse.self, from: data)
    //
    //            self.randomRecipes = recipes.recipes
    //        } catch {
    //            print("Error \(error)")
    //            return
    //        }
    //    }
}

#Preview {
    RecipeListView()
        .environmentObject(RandomRecipeViewModel())
        .environmentObject(FavoritesViewModel())
    
}
