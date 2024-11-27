//
//  SearchFilter.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 15.11.24.
//

import Foundation

enum SearchFilter: String, CaseIterable, Identifiable {
    case all, vegetarian, glutenFree, ketogenic, lactoVegetarian, vegan, ovoVegetarian, pesctarian, paleo, primal, lowFodmap, whole30
    
    var id: String { rawValue }
    
    var name: String {
        switch self {
        case .vegetarian: "Vegetarian"
        case .glutenFree: "Gluten Free"
        case .ketogenic: "Ketogenic"
        case .lactoVegetarian: "Lacto-Vegetarian"
        case .vegan: "Vegan"
        case .ovoVegetarian: "Ovo-Vegetarian"
        case .pesctarian: "Pesctarian"
        case .paleo: "Paleo"
        case .primal: "Primal"
        case .lowFodmap: "Low FODMAP"
        case .whole30: "Whole30"
        default: "All"
        }
    }

    var url: String {
        switch self {
        case .vegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=vegetarian&apiKey=\(apiKey)"
        case .glutenFree: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=gluten-free&apiKey=\(apiKey)"
        case .ketogenic: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=ovo-ketogenic&apiKey=\(apiKey)"
        case .lactoVegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=lacto-vegetarian&apiKey=\(apiKey)"
        case .vegan: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=vegan&apiKey=\(apiKey)"
        case .ovoVegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=ovo-vegetarian&apiKey=\(apiKey)"
        case .pesctarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=pesctarian&apiKey=\(apiKey)"
        case .paleo: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=paleo&apiKey=\(apiKey)"
        case .primal: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=primal&apiKey=\(apiKey)"
        case .lowFodmap: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=pesctarian&apiKey=\(apiKey)"
        case .whole30: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&diet=whole30&apiKey=\(apiKey)"
        default: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=15&apiKey=\(apiKey)"
        }
    }
}
