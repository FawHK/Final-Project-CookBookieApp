//
//  RandomRecipeRepo.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation

class RandomRecipeRepo: RandomRecipeRepoProtocol {
    func getRandomRecipe() async throws -> RecipeResponse {
        let urlString = "https://api.spoonacular.com/recipes/random?number=2&apiKey=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let headers = [
            "Content-Type": "application/json"
        ]
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.allHTTPHeaderFields = headers
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(RecipeResponse.self, from: data)
    }
}


// MARK: - MOCKING API

protocol RandomRecipeRepoProtocol {
    func getRandomRecipe() async throws -> RecipeResponse
}

struct MockRandomRecipeRepo: RandomRecipeRepoProtocol {
    
    func getRandomRecipe() async throws -> RecipeResponse {
        let recipes = (1...10).map { _ in makeMockRecipe() } // Generate 10 recipes
        return RecipeResponse(recipes: recipes)
    }
    
    // Function to create a mock Recipe
    private func makeMockRecipe() -> Recipe {
        return Recipe(
            vegetarian: true,
            vegan: false,
            glutenFree: true,
            dairyFree: false,
            veryHealthy: true,
            cheap: true,
            veryPopular: false,
            sustainable: true,
            lowFodmap: nil,
            weightWatcherSmartPoints: 10,
            gaps: nil,
            aggregateLikes: 250,
            healthScore: 90,
            pricePerServing: 5.99,
            extendedIngredients: [makeMockIngredient()],
            id: Int.random(in: 1...1000),
            title: "Mock Recipe Title",
            readyInMinutes: 30,
            servings: 4,
            sourceURL: "https://example.com/recipe",
            image: "https://i0.wp.com/www.thegluttonlife.com/wp-content/uploads/2020/11/chicken-fennel-traybake-10-1.jpg?fit=1024%2C683&ssl=1",
            nutrition: makeMockNutrition(),
            summary: "This is a mock summary for the recipe.",
            dishTypes: ["main course"],
            diets: ["Vegetarian", "Gluten Free"],
            instructions: "1. Prepare ingredients.\n2. Cook for 30 minutes.\n3. Serve hot.",
            analyzedInstructions: [makeMockAnalyzedInstruction()],
            spoonacularScore: 85.0,
            spoonacularSourceURL: "https://example.com/spoonacular"
        )
    }
    
    // Helper function for a mock ingredient
    private func makeMockIngredient() -> ExtendedIngredient {
        return ExtendedIngredient(
            id: Int.random(in: 1...100),
            aisle: "Produce",
            image: "ingredient.png",
            name: "Tomato",
            nameClean: "tomato",
            original: "1 Tomato, diced",
            originalName: "Tomato",
            amount: 1.0,
            unit: "piece",
            measures: Measures(
                us: Metric(amount: 1, unitShort: "pcs", unitLong: "piece"),
                metric: Metric(amount: 1, unitShort: "pcs", unitLong: "piece")
            )
        )
    }
    
    // Helper function for mock nutrition data
    private func makeMockNutrition() -> Nutrition {
        return Nutrition(
            ingredients: [makeMockNutritionIngredient()],
            caloricBreakdown: CaloricBreakdown(percentProtein: 20, percentFat: 30, percentCarbs: 50),
            weightPerServing: WeightPerServing(amount: 200, unit: "g")
        )
    }
    
    // Helper function for a mock nutrition ingredient
    private func makeMockNutritionIngredient() -> NutritionIngredient {
        return NutritionIngredient(id: Int.random(in: 1...100), name: "Protein", amount: 10.0, unit: "g")
    }
    
    // Helper function for a mock analyzed instruction
    private func makeMockAnalyzedInstruction() -> AnalyzedInstruction {
        return AnalyzedInstruction(
            name: "Main Steps",
            steps: [
                Step(number: 1, step: "Dice the tomatoes.", ingredients: [StepIngredient(id: 1, name: "Tomato", image: "tomato.png")], equipment: nil),
                Step(number: 2, step: "Cook tomatoes on medium heat.", ingredients: nil, equipment: [Equipment(id: 1, name: "Pan", image: "pan.png")])
            ]
        )
    }
}
