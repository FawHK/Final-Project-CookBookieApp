//
//  RandomRecipeViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation


@MainActor
class RandomRecipeViewModel: ObservableObject {
    
    // MARK: - Properties
    
    private let randomRecipeRepo: RandomRecipeRepo
    
    @Published var randomRecipes: [Recipe] = []
    @Published var favorites: [Recipe] = []
    
    // MARK: - init
    
    init(repository: RandomRecipeRepo = RandomRecipeRepo()) {
        self.randomRecipeRepo = repository
        fetchRandomRecipe()
    }

    
    // MARK: - Functions
    
   
    func fetchRandomRecipe() {
        guard randomRecipes.isEmpty else {
            return
        }
        Task {
            do {
                let response = try await randomRecipeRepo.getRandomRecipe()
                randomRecipes.append(contentsOf: response.recipes)
//                print("\(response.recipes.count)")
            } catch {
                print(error)
            }
        }
    }

}
