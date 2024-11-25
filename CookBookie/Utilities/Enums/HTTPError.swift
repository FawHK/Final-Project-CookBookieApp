//
//  HTTPError.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 30.10.24.
//

import Foundation

enum HTTPError: Error {
    case invalidURL, fetchFailed
    
    var message: String {
        switch self {
        case .invalidURL: "Invalid URL"
        case .fetchFailed: "Loading Failed, please check your Internet connection or try again later"
        }
    }
}
