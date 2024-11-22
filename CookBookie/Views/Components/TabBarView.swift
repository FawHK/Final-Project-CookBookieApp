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
                Image(icon)
                    .resizable()
                    .frame(width: 26, height: 26)
                    .colorMultiply(isSelected ? .primaryOrange : .customLightGray)
                    .padding(.bottom, 6)
                
                Text(title)
                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize - 2))
                    .foregroundStyle(isSelected ? .primaryOrange : .customLightGray)
            }
        }
    }
}
// font(.custom(isSelected ? CustomFont.clashMedium : CustomFont.clashRegular, size: Values.minimumTextSize))
