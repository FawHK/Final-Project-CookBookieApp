//
//  SearchRecipeRepo.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 14.11.24.
//

import Foundation


class SearchRecipeRepo {
    func getSearchedRecipe(query: String) async throws -> SearchRecipeResponse {
        let urlString = "https://api.spoonacular.com/recipes/complexSearch?query=\(query)&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&addRecipeInstructions=true&number=5&apiKey=\(apiKey)"
        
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
        return try JSONDecoder().decode(SearchRecipeResponse.self, from: data)
    }
}
