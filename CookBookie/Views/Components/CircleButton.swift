//
//  CircleButtonView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 04.11.24.
//

import SwiftUI

struct CircleButton: View {
    
    // MARK: - Properties
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    var foregroundColor: Color = .white
    let icon: String
    let action: () -> Void
    
    
    
    // MARK: - Body
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title2)
                .padding(Values.minorPadding)
                .frame(minWidth: 48, minHeight: 48)
                .background(gradient)
                .foregroundStyle(foregroundColor)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
    
}


#Preview {
    CircleButton(icon: "heart") { }
}
