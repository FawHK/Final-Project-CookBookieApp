//
//  FavoritesViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 05.11.24.
//

import Foundation
import SwiftUI
import FirebaseFirestore


class FavoritesViewModel: ObservableObject {
    
    // MARK: - Properties
    
    static let shared = FavoritesViewModel()
    
    @Published var favorites: [FireRecipe] = []
    @Published var selectedRecipes: [String: Bool] = [:]
    @Published var errorMessage: String?
    
    private var listener: ListenerRegistration?
    
    
    
    // MARK: - init
    
    init() {
        fetchFavorites()
    }
    
    
    
    // MARK: - Functions
    
    func clearData() {
        favorites.removeAll()
        selectedRecipes.removeAll()
        listener?.remove()
    }
    
    func isRecipeFavrorised(_ recipe: Recipe) -> Bool {
        favorites.contains { $0.title == recipe.title }
    }
    
    func addRecipeAsFav(_ recipe: Recipe) {
        if isRecipeFavrorised(recipe) {
            deleteRecipe(with: recipe.title)
            
            if let removeRecipe = self.favorites.firstIndex(where: { $0.title == recipe.title }) {
                favorites.remove(at: removeRecipe)
            }
        } else {
            addRecipe(recipe)
        }
    }
    
    private func addRecipe(_ recipe: Recipe?) {
        guard let userId = FirebaseManager.shared.userId, let recipe else { return }
        
        let document = FireRecipe(userId: userId, recipe: recipe)
        do {
            let docRef = try FirebaseManager.shared.database.collection("Recipes").addDocument(from: document)
            
            var newRecipe = FireRecipe(userId: userId, recipe: recipe)
            newRecipe.id = docRef.documentID
            favorites.append(newRecipe)
            
        } catch let error {
            self.errorMessage = "Error saving Recipe, try again later"
            print("Error saving Recipe", error)
        }
    }
    
    func deleteRecipe(with title: String?) {
        guard let title, let id = favorites.first(where: { $0.title == title })?.id else { return }
        
        FirebaseManager.shared.database.collection("Recipes").document(id).delete() { error in
            if error != nil {
                self.errorMessage = "Recipe could not be deleted, try again later"
                print("Recipe can not be deleted")
                return
            }
        }
    }
    
    /*private*/ func fetchFavorites() {
        guard let userId = FirebaseManager.shared.userId else { return }
        
        listener = FirebaseManager.shared.database.collection("Recipes")
            .whereField("userId", isEqualTo: userId)
            .order(by: "addedOn", descending: true)
            .addSnapshotListener { querySnapshot, error in
                if let error {
                    self.errorMessage = "Laoding Favorties from Database Failed, please try again later!"
                    print(error)
                    return
                }
                
                guard let documents = querySnapshot?.documents else {
                    print("Error loading Favorites")
                    return
                }
                
                self.favorites = documents.compactMap {
                    try? $0.data(as: FireRecipe.self)
                }
            }
    }
    
    func deleteAllFavs() {
        guard let userId = FirebaseManager.shared.userId else { return }
        
        FirebaseManager.shared.database.collection("Recipes")
            .whereField("userId", isEqualTo: userId).getDocuments { querySnapshot, error  in
                if error != nil {
                    self.errorMessage = "Your Favorites could be deleted"
                    print("Your Favorites could be deleted")
                    return
                }
                guard let documents = querySnapshot?.documents else { return }
                
                for document in documents {
                    document.reference.delete() { error in
                        if error != nil {
                            self.errorMessage = "Deleting Failed"
                        } else {
                            print("Favorites deleted successfully")
                        }
                    }
                }
            }
    }
    
    // MARK: - Recipe Selecting & Deleting
    
    
    func toggleSelection(for recipe: FireRecipe) {
        let recipeId = recipe.id ?? ""
        if selectedRecipes[recipeId] == true {
            selectedRecipes[recipeId] = false
        } else {
            selectedRecipes[recipeId] = true
        }
    }
    
    func isRecipeSelected(_ recipe: FireRecipe) -> Bool {
        selectedRecipes[recipe.id ?? ""] ?? false
    }
    
    func deleteSelectedRecipes() {
        let selectedRecipesIds = favorites.filter { recipe in
            let recipeId = recipe.id ?? ""
            return selectedRecipes[recipeId] == true
        }
        
        for recipe in selectedRecipesIds {
            deleteRecipe(with: recipe.title)
            
            if let removeRecipe = self.favorites.firstIndex(where: { $0.title == recipe.title }) {
                favorites.remove(at: removeRecipe)
            }
            
            if let recipeId = recipe.id {
                selectedRecipes[recipeId] = false
            }
        }
    }
}
