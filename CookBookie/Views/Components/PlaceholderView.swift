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
    var subtitle: String = ""
    let foregroundStyle: Color
    
    
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: icon)
                .font(.system(size: 150))
                .foregroundStyle(foregroundStyle.opacity(0.3))
            
            VStack(spacing: 0) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                }
            }
            
            Spacer()
        }
        .foregroundStyle(foregroundStyle)
    }
}

#Preview {
    PlaceholderView(icon: "heart", title: "Favorites", subtitle: "", foregroundStyle: .gray.opacity(0.3))
}
