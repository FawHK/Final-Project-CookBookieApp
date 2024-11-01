//
//  FireUser.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import Foundation

struct FireUser: Codable {
    
    let id: String
    let email: String?
    var name: String?
    var userName: String?
    let registeredOn: Date
    
}
