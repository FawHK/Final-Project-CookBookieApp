//
//  PlaceholderView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 08.11.24.
//

import SwiftUI

struct PlaceholderView: View {
    
    // MARK: - Properties
    
    let icon: String
    let title: String
    let foregroundStyle: Color
    
    
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: icon)
                .font(.system(size: 150))
                
            VStack(spacing: 0) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                
            }
            
            Spacer()
        }
        .foregroundStyle(foregroundStyle)
    }
}

#Preview {
    PlaceholderView(icon: "heart", title: "Favorites", foregroundStyle: .gray.opacity(0.3))
}
