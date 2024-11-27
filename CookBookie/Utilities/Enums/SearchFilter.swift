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
        case .vegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=vegetarian&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .glutenFree: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=gluten-free&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .ketogenic: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=ovo-ketogenic&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .lactoVegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=lacto-vegetarian&apiKey=207033eaf02c4176b3107e83b24919dc)"
        case .vegan: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=vegan&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .ovoVegetarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=ovo-vegetarian&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .pesctarian: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=pesctarian&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .paleo: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=paleo&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .primal: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=primal&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .lowFodmap: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=pesctarian&apiKey=207033eaf02c4176b3107e83b24919dc"
        case .whole30: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&diet=whole30&apiKey=207033eaf02c4176b3107e83b24919dc"
        default: "https://api.spoonacular.com/recipes/complexSearch?query={query}&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&apiKey=207033eaf02c4176b3107e83b24919dc"
        }
    }
}
