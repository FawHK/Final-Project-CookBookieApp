//
//  TabBarView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 01.11.24.
//

import SwiftUI

struct TabBarView: View {
    
    // MARK: - Properties
    
    let icon: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    
    // MARK: - Body
    
    var body: some View {
        Button(action: action) {
            VStack {
                Image(systemName: icon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(isSelected ? .primaryOrange : .text)
                    
                Text(title)
                    .font(.footnote)
                    .foregroundStyle(isSelected ? .primaryOrange : .text)
            }
        }
    }
}
