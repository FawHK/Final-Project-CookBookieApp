//
//  RandomRecipe.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation

struct RecipeResponse: Codable {
    let recipes: [Recipe]
    
}

struct SearchRecipeResponse: Codable {
    let results: [Recipe]
}


struct Recipe: Codable, Identifiable {
    var mealType: String {
        if vegetarian {
            return "Vegetarian"
        } else if vegan {
            return "Vegan"
        } else if glutenFree {
            return "Gluten Free"
        } else if dairyFree {
            return "Dairy Free"
        } else {
            return "Other"
        }
    }
    let vegetarian, vegan, glutenFree, dairyFree: Bool
    let veryHealthy, cheap, veryPopular, sustainable: Bool?
    let lowFodmap: Bool?
    let weightWatcherSmartPoints: Int?
    let gaps: String?
    let aggregateLikes, healthScore: Int?
    let pricePerServing: Double?
    let extendedIngredients: [ExtendedIngredient]?
    let id: Int
    let title: String
    let readyInMinutes, servings: Int?
    let sourceURL: String?
    let image: String?
    let nutrition: Nutrition?
    let summary: String?
    let dishTypes, diets: [String]?
    let instructions: String?
    let analyzedInstructions: [AnalyzedInstruction]?
    let spoonacularScore: Double?
    let spoonacularSourceUrl: String?
    
}

// MARK: - AnalyzedInstruction
struct AnalyzedInstruction: Codable {
    let name: String?
    var steps: [Step]? = []
}

// MARK: - Step
struct Step: Codable, Identifiable {
    var id: Int { number ?? UUID().hashValue }
    let number: Int?
    let step: String?
    var ingredients: [StepIngredient]? = []
    var equipment: [Equipment]? = []
}

// MARK: - StepIngredient
struct StepIngredient: Codable, Identifiable {
    let id: Int
    let name, image: String?
}

// MARK: - StepIngredient
struct Equipment: Codable, Identifiable {
    let id: Int?
    let name, image: String?
}

// MARK: - ExtendedIngredient
struct ExtendedIngredient: Codable, Identifiable {
    let id: Int
    let aisle, image, name: String?
    let nameClean, original, originalName: String?
    let amount: Double?
    let unit: String?
    let measures: Measures?
}

// MARK: - Measures
struct Measures: Codable {
    let us, metric: Metric?
}

// MARK: - Metric
struct Metric: Codable {
    let amount: Double?
    let unitShort, unitLong: String?
}

// MARK: - Nutrition
struct Nutrition: Codable {
    let nutrients, flavonoids: [Flavonoid]?
    let properties: [NutritionProperty]?
    let ingredients: [NutritionIngredient]?
    let caloricBreakdown: CaloricBreakdown?
    let weightPerServing: WeightPerServing?
}

// MARK: - Nutrition Properties
struct NutritionProperty: Codable {
    let name: String?
    let amount: Double?
    let unit: String?
}

// MARK: - CaloricBreakdown
struct CaloricBreakdown: Codable {
    let percentProtein, percentFat, percentCarbs: Double?
}

// MARK: - Flavonoid
 struct Flavonoid: Codable {
    let name: String?
    let amount: Double?
    let unit: String?
    let percentOfDailyNeeds: Double?
 }

// MARK: - NutritionIngredient
struct NutritionIngredient: Codable {
    let id: Int
    let name: String?
    let amount: Double?
    let unit: String?
    let nutrients: [Flavonoid]?
}

// MARK: - WeightPerServing
struct WeightPerServing: Codable {
    let amount: Int?
    let unit: String?
}
