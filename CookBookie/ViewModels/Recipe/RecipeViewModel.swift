//
//  RandomRecipeViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation


@MainActor
class RecipeViewModel: ObservableObject {
    
    // MARK: - Properties
    
    private let randomRecipeRepo: RandomRecipeRepoProtocol
    private let searchRecipeRepo: SearchRecipeRepo
    
    @Published var recipes: [Recipe] = []
    @Published var searchInput: String = ""
    @Published var filter: SearchFilter = .all
    @Published var errorMessage: String?
    
    
    
    // MARK: - init
    
    init(randomRepo: RandomRecipeRepo = RandomRecipeRepo(),
         searchRepo: SearchRecipeRepo = SearchRecipeRepo()) {
        self.randomRecipeRepo = randomRepo
        self.searchRecipeRepo = searchRepo
        fetchRecipes()
    }
    
    
    // MARK: - Functions
    
    func fetchRecipes() {
        recipes.removeAll()
        Task {
            do {
                let randomResponse: RecipeResponse
                let searchResponse: SearchRecipeResponse
                if searchInput.isEmpty {
                    randomResponse = try await randomRecipeRepo.getRandomRecipe()
                    recipes.append(contentsOf: randomResponse.recipes)
                } else {
                    searchResponse = try await searchRecipeRepo.getSearchedRecipe(query: searchInput, filter: filter)
                    recipes.append(contentsOf: searchResponse.results)
                }
            } catch {
                self.errorMessage = HTTPError.fetchFailed.message
                print(HTTPError.fetchFailed.message)
            }
        }
    }
}
