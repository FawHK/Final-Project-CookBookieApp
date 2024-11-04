//
//  RecipeDetailsView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 03.11.24.
//

import SwiftUI

struct RecipeDetailsView: View {
    
    // MARK: - Properties
    
    //    @EnvironmentObject var randomRecipeViewModel: RandomRecipeViewModel
    
    let recipe: Recipe
    
    
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            Color.primaryBackground
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    Text("Details")
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                        .fontDesign(.rounded)
                        .bold()
                        .padding(.bottom, 50)
                    
                    AsyncImage(url: URL(string: "https://img.spoonacular.com/recipes/651437-556x370.jpg")) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity, maxHeight: 225)
                        
                        
                    } placeholder: {
                        ZStack {
                            Image(.noPic)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 240)
                                .opacity(0.2)
                            Text("No Image Found")
                                .font(.caption)
                                .fontDesign(.monospaced)
                                .opacity(0.5)
                        }
                    }
                    
                    Text(recipe.title)
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.top, 20)
                        .multilineTextAlignment(.center)
                    
                    HStack {
                        Text("Meal Type: ")
                            .font(.title3)
                            .bold()
                            .foregroundStyle(.white)
                        
                        VStack {
                            Text(recipe.mealType)
                                .font(.title3)
                                .foregroundStyle(.white)
                        }
                    }
                    .padding()
                    .padding(.top)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack {
                        Text("Ingredients: ")
                            .font(.title3)
                            .bold()
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        if let ingredients = recipe.extendedIngredients {
                            ForEach(ingredients, id: \.name) { ingredient in
                                Text("· \(ingredient.name?.capitalized ?? "")")
                                    .font(.callout)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .task {
            fetchRecipesFromJSON()
        }
    }
    
    // MARK: - Functions
    
    
    func fetchRecipesFromJSON() {
        guard let path = Bundle.main.path(forResource: "RecipeJSON", ofType: "json") else {
            print("File doesn't exist")
            return
        }
        do {
            let data = try Data(contentsOf: URL(filePath: path))
            //            let recipes = try JSONDecoder().decode(RecipeResponse.self, from: data).recipes
            
            //            self.randomRecipes = recipes.recipes
        } catch {
            print("Error \(error)")
            return
        }
    }
}

#Preview {
    RecipeDetailsView(recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"))
}
