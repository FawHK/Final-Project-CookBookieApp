//
//  FavoriteView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 07.11.24.
//

import SwiftUI

struct FavoriteView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    
    let recipe: Recipe
    
    @Binding var selectedRecipe: FireRecipe
    @Binding var isDeleting: Bool
   
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: recipe.image ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                    .overlay {
                        RoundedRectangle(cornerRadius: Values.cornerRadius)
                            .stroke(.primaryOrange)
                    }
            } placeholder: {
                ZStack {
                    Image(.noPic)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 48)
                        .opacity(0.2)
                        .padding()
                        .overlay {
                            RoundedRectangle(cornerRadius: Values.cornerRadius)
                                .stroke(.primaryOrange.opacity(0.5))
                        }
                }
            }
            
            HStack {
                Text(recipe.title)
                    .padding()
                    .font(.system(size: Values.minimumTextSize))
                    .bold()
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(height: 80)
                
                if !isDeleting {
                    Image("arrow")
                        .padding()
                } else {
                    Image(systemName: favoritesViewModel.isRecipeSelected(selectedRecipe) ? "checkmark.square.fill" : "square")
                        .tint(favoritesViewModel.isRecipeSelected(selectedRecipe) ? .primaryOrange : .white)
                        .padding()
                        .onTapGesture {
                            favoritesViewModel.toggleSelection(for: selectedRecipe)
                        }
                }
            }
            .background(.secondaryBackground)
            .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    // MARK: - Functions
    
    private func shortenTitle(_ title: String, length: Int) -> String {
        if title.count > length {
            let index = title.index(title.startIndex, offsetBy: length)
            return "\(title[..<index])..."
        } else {
            return title
        }
    }
}

#Preview {
    FavoriteView(recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"), selectedRecipe: .constant(FireRecipe(userId: "", recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"))), isDeleting: .constant(true))
        .environmentObject(FavoritesViewModel())
}
