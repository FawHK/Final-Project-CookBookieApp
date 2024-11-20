//
//  RecipeListView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import SwiftUI

struct RecipeListView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var recipeViewModel: RecipeViewModel
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    
    //    @State private var randomRecipes: [Recipe] = []
    
    @State private var showNavigationBar: Bool = true
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    TextFieldView(header: "", title: "Recipe, Meal Type, Cuisines...", showMagnifier: true, magnifierAction: fetch, input: $recipeViewModel.searchInput)
                    
                    FilterPickerView(selectedFilter: $recipeViewModel.filter)
                    
                    ErrorView(message: recipeViewModel.errorMessage)
                        .position(x: 200, y: 250)
                    
                    ScrollView(showsIndicators: false) {
                        ForEach(recipeViewModel.recipes) { recipe in
                            NavigationLink(destination: RecipeDetailsView(recipe: recipe)) {
                                CardView(image: recipe.image ?? "", text: recipe.title)
                                    .overlay(
                                        HStack {
                                            CircleButton(icon: favouritesViewModel.isRecipeFavrorised(recipe) ? "heart.fill" : "heart") {
                                                favouritesViewModel.addRecipeAsFav(recipe)
                                            }
                                        }
                                            .padding(.trailing, Values.minorPadding - 6)
                                            .padding(.top, Values.minorPadding - 6),
                                        alignment: .topTrailing
                                    )
                            }
                        }
                    }
                    .refreshable {
                        fetch()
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
            .navigationBarTitleDisplayMode(.inline)
            //            .task {
            //                fetchRecipesFromJSON()
            //            }
        }
        .tint(.primaryOrange)
    }
    
    // MARK: - Functions
    
    private func fetch() {
        recipeViewModel.fetchRecipes()
    }
    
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
        .environmentObject(RecipeViewModel())
        .environmentObject(FavouritesViewModel())
        .environmentObject(UserViewModel())
        .environmentObject(ShoppingListViewModel())
}
