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
        VStack(spacing: Values.minorPadding) {
            Spacer()
            
            Image(systemName: icon)
                .font(.system(size: 150))
                .foregroundStyle(foregroundStyle.opacity(0.3))
            
            VStack(spacing: 0) {
                Text(title)
                    .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                    .multilineTextAlignment(.center)
                
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.custom(CustomFont.clashMedium, size: Values.mediumTextSize + 4))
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
