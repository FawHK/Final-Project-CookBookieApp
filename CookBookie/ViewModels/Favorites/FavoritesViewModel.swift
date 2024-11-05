//
//  FavoritesViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 05.11.24.
//

import Foundation

class FavoritesViewModel: ObservableObject {
    
    // MARK: - Properties
    
    @Published var favorites: [FireRecipe] = []
    
    
    
    // MARK: - init
    
    init() {
        fetchFavorites()
    }
    
    
    
    // MARK: - Functions
    
    func isRecipeFavrorised(_ recipe: Recipe) -> Bool {
        favorites.contains { $0.title == recipe.title }
    }
    
    func addRecipeAsFav(_ recipe: Recipe) {
        if isRecipeFavrorised(recipe) {
            deleteRecipe(with: recipe.title)
            
            if let userId = FirebaseManager.shared.userId {
                if let removeRecipe = self.favorites.firstIndex(where: { $0.title == recipe.title }) {
                    favorites.remove(at: removeRecipe)
                }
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
            print("Error saving Recipe", error)
        }
        
    }
    
    private func deleteRecipe(with title: String?) {
        guard let title, let id = favorites.first(where: { $0.title == title })?.id else { return }
        
        FirebaseManager.shared.database.collection("Recipes").document(id).delete() { error in
            if error != nil {
                print("Recipe can not be deleted")
                return
            }
        }
    }
    
    private func fetchFavorites() {
        guard let userId = FirebaseManager.shared.userId else { return }
        
        FirebaseManager.shared.database.collection("Recipes")
            .whereField("userId", isEqualTo: userId)
            .order(by: "addedOn", descending: false)
            .addSnapshotListener { querySnapshot, error in
                if let error {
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
}
