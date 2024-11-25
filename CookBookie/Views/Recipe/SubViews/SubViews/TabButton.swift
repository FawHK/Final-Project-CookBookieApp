//
//  TabButton.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 25.11.24.
//

import SwiftUI

struct TabButton: View {
    let title: String
    var isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        HStack {
            Button(action: action) {
                Text(title)
                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                    .foregroundStyle(isSelected ? .white : .gray)
                    .padding()
                    .lineLimit(1)
                    .background(
                        Group {
                            if isSelected {
                                RoundedRectangle(cornerRadius: Values.cornerRadius)
                                    .fill(Color.accentColor)
                                
                            }
                        }
                    )
            }
            
        }
    }
}
