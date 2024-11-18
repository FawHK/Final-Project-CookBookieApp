//
//  FireRecipe.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import Foundation
import FirebaseFirestore

struct FireRecipe: Codable, Identifiable {
    
    // MARK: - Properties
    
    @DocumentID var id: String?
    
    var userId: String
    let title: String
    let recipe: Recipe
    var addedOn: Date
    
    
    
    // MARK: - Init
    init(userId: String, recipe: Recipe) {
        self.userId = userId
        self.title = recipe.title
        self.recipe = recipe
        self.addedOn = Date()
    }
}
