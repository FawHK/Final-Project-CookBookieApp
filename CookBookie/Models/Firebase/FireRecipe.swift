//
//  FireRecipe.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import Foundation
import FirebaseFirestore

struct FireRecipe: Codable, Identifiable {
    
    @DocumentID var id: String?
    
    var title: String
    var addedOn: Date
    var userId: String
}
