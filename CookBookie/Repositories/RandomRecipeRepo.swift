//
//  RandomRecipeRepo.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation

class RandomRecipeRepo {
    func getRandomRecipe() async throws -> RecipeResponse {
        let urlString = "https://api.spoonacular.com/recipes/random?number=5&apiKey=207033eaf02c4176b3107e83b24919dc"
        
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
