//
//  ErrorView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 19.11.24.
//

import SwiftUI

struct ErrorView: View {
    
    // MARK: - Properties
    
    let message: String?
    
    
    
    // MARK: - Body
    
    var body: some View {
        if let errorMessage = message {
            VStack {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle())
                Text(errorMessage)
                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                    .padding()
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                
            }
        }
    }
}

#Preview {
    ErrorView(message: "")
}
