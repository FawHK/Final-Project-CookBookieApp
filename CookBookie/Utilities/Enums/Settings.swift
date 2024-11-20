//
//  Settings.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 11.11.24.
//

import Foundation


enum Settings: String, CaseIterable, Identifiable {
    case appLanguage, privacyPolicy, contactUs, logOut, deleteAccount, reset
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .appLanguage: "App Language"
        case .privacyPolicy: "Privacy Policy"
        case .contactUs: "Contact Us"
        case .logOut: "Log out"
        case .deleteAccount: "Delete Account"
        case .reset: "Reset App"
        }
    }
    
    var icon: String {
        switch self {
        case .appLanguage: "globe"
        case .privacyPolicy: "exclamationmark.shield"
        case .contactUs: "bubble"
        case .logOut: "figure.walk.departure"
        case .deleteAccount: "trash"
        case .reset: "arrow.clockwise"
        }
    }
}
