//
//  SearchRecipeRepo.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 14.11.24.
//

import Foundation


class SearchRecipeRepo {
    func getSearchedRecipe(query: String, filter: SearchFilter) async throws -> SearchRecipeResponse {
        let urlString = filter.url.replacingOccurrences(of: "{query}", with: query)
        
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
