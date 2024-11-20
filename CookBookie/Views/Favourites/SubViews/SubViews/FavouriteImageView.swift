//
//  FavoriteImageView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 13.11.24.
//

import SwiftUI
import SDWebImageSwiftUI

struct FavouriteImageView: View {
    
    // MARK: - Properties
    
    let image: String
    
    
    
    // MARK: - Body
    
    var body: some View {
        WebImage(url: URL(string: image )) { image in
            image
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                .overlay {
                    RoundedRectangle(cornerRadius: Values.cornerRadius)
                        .stroke(.primaryOrange)
                }
        } placeholder: {
            ZStack {
                Image(.noPic)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
                    .opacity(0.2)
                    .padding()
                    .overlay {
                        RoundedRectangle(cornerRadius: Values.cornerRadius)
                            .stroke(.primaryOrange.opacity(0.5))
                    }
            }
        }
    }
}

#Preview {
    FavouriteImageView(image: "")
}
