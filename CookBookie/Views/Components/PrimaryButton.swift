//
//  PrimaryButton.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 29.10.24.
//

import SwiftUI

struct PrimaryButton: View {
    
    // MARK: - Properties
    
    let title: String
    let foregroundColor: Color = .white
    let backgroundColor: Color
    let action: () -> Void
    
    
    
    // MARK: - Body
    
    var body: some View {
        Button(action: action ) {
            Text(title)
                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                .padding()
                .foregroundStyle(foregroundColor)
                .frame(maxWidth: 360, alignment: .center)
                .background(backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
        }
    }
}

#Preview {
    PrimaryButton(title: "button", backgroundColor: .primaryOrange) { }
}
