//
//  MenuView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 08.11.24.
//

import SwiftUI

struct MenuView: View {
    
    // MARK: - Properties
    
    //    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    //
    //    var recipe: Recipe?
    
    @Binding var isDeleting: Bool
    
    
    // MARK: - Body
    
    var body: some View {
        Menu {
            Button {
                isDeleting.toggle()
            } label: {
                Text("Edit")
            }
        } label: {
            Image(systemName: "ellipsis.circle")
                .tint(.primaryOrange)
        }
    }
}

// #Preview {
//    MenuView(recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"), isDeleting: .constant(true))
//        .environmentObject(FavoritesViewModel())
// }
