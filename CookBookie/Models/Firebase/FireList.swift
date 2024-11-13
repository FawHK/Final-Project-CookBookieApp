//
//  FireList.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 12.11.24.
//

import Foundation
import FirebaseFirestore

struct FireList: Codable, Identifiable {
    
    // MARK: - Propeties
    
    @DocumentID var id: String?
    
    var userId: String
    var title: String?
    var ingredients: [ExtendedIngredient]
    var addedOn: Date
}
