//
//  ImageView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 04.11.24.
//

import SwiftUI
import SDWebImageSwiftUI


struct ImageView: View {
    
    // MARK: - Properties
    
    let image: String
    
    
    
    // MARK: - Body
    
    var body: some View {
        WebImage(url: URL(string: image)) { image in
            image
                .resizable()
//                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: 300)
            
            
        } placeholder: {
            ZStack {
                Image(.noPic)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: 300)
                    .opacity(0.2)
                
                Text("No Image Found")
                    .font(.subheadline)
                    .fontDesign(.monospaced)
                    .opacity(0.5)
            }
        }
    }
}

#Preview {
    ImageView(image: "")
}
