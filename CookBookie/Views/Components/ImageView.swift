//
//  ImageView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 04.11.24.
//

import SwiftUI

struct ImageView: View {
    
    // MARK: - Properties
    
    let image: String
//    let action: () -> Void
    
    
    
    // MARK: - Body
    
    var body: some View {
        AsyncImage(url: URL(string: image)) { image in
            image
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: 225)
            
            
        } placeholder: {
            ZStack {
                Image(.noPic)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 240)
                    .opacity(0.2)
                Text("No Image Found")
                    .font(.caption)
                    .fontDesign(.monospaced)
                    .opacity(0.5)
            }
        }
    }
}

#Preview {
    ImageView(image: "https://img.spoonacular.com/recipes/651437-556x370.jpg")
}
