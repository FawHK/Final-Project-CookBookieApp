//
//  RecipeDetailsView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 03.11.24.
//

import SwiftUI
import SDWebImageSwiftUI

struct RecipeDetailsView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    @EnvironmentObject private var userViewModel: UserViewModel
    
    @Environment(\.isTabBarHidden) private var isTabBarHidden: Binding<Bool>?
    
    let recipe: Recipe
    
    @State private var showSheet: Bool = false
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack {
                        ImageView(image: recipe.image ?? "")
                            .overlay(
                                HStack {
                                    if userViewModel.user?.email == nil {
                                        CircleButton(icon: favouritesViewModel.isRecipeFavrorised(recipe) ? "heart.fill" : "heart", action: favoriseRecipe)
                                    } else {
                                        CircleButton(icon: "checklist.rtl") { showSheet.toggle() }
                                        
                                        CircleButton(icon: favouritesViewModel.isRecipeFavrorised(recipe) ? "heart.fill" : "heart", action: favoriseRecipe)
                                    }
                                }
                                    .padding(.trailing, Values.minorPadding - 6)
                                    .padding(.top, Values.minorPadding - 6),
                                alignment: .topTrailing
                            )
                        
                        Text(recipe.title)
                            .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                            .foregroundStyle(.white)
                            .padding(.horizontal, Values.minorPadding)
                            .padding(.top, Values.minorPadding + 4)
                            .multilineTextAlignment(.center)
                        
                        HStack {
                            Text("Meal Type: ")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                                .foregroundStyle(.white)
                            
                            Text(recipe.mealType)
                                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 6))
                                .foregroundStyle(.white)
                        }
                        .padding()
                        .padding(.top)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        HStack {
                            Text("Ready in: ")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                                .foregroundStyle(.white)
                            
                            Text("\(recipe.readyInMinutes ?? 0) min.")
                                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 6))
                                .foregroundStyle(.white)
                        }
                        .padding(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack {
                            Text("Ingredients: ")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            if let ingredients = recipe.extendedIngredients {
                                let uniqueIngredients = Dictionary(grouping: ingredients, by: { $0.id }).compactMap { $0.value.first }
                                ForEach(Array(uniqueIngredients.enumerated()).sorted(by: { $0.element.nameClean ?? "" < $1.element.nameClean ?? "" }), id: \.offset) { _, ingredient in
                                    Text("• \(ingredient.nameClean?.capitalized ?? "")")
                                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                                        .foregroundStyle(.white)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Details")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
            .sheet(isPresented: $showSheet) {
                ListSheetView(recipe: recipe, showSheet: $showSheet)
                    .presentationDetents([.medium, .large])
            }
            
        }
        .onAppear {
            isTabBarHidden?.wrappedValue = true
        }
        .onDisappear {
            withAnimation(.easeOut(duration: 0.2)) {
                isTabBarHidden?.wrappedValue = false
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        //        .task {
        //            fetchRecipesFromJSON()
        //        }
    }
    
    // MARK: - Functions
    
    //    func fetchRecipesFromJSON() {
    //        guard let path = Bundle.main.path(forResource: "RecipeJSON", ofType: "json") else {
    //            print("File doesn't exist")
    //            return
    //        }
    //        do {
    //            _ = try Data(contentsOf: URL(filePath: path))
    //            //            let recipes = try JSONDecoder().decode(RecipeResponse.self, from: data).recipes
    //
    //            //            self.randomRecipes = recipes.recipes
    //        } catch {
    //            print("Error \(error)")
    //            return
    //        }
    //    }
    
    private func favoriseRecipe() {
        favouritesViewModel.addRecipeAsFav(recipe)
    }
    
    private func saveList() {
        shoppingListViewModel.setList(recipe)
    }
}

#Preview {
    RecipeDetailsView(recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"))
        .environmentObject(FavouritesViewModel())
        .environmentObject(ShoppingListViewModel())
        .environmentObject(UserViewModel())
}
