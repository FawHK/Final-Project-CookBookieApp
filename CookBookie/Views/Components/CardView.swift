//
//  CardView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 01.11.24.
//

import SwiftUI

struct CardView: View {
    
    // MARK: - Properties
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    
    let image: String
    let text: String
    
    // MARK: - Body
    
    var body: some View {
        VStack {
//            Text("More Details")
//                .font(.caption)
//                .foregroundStyle(.primaryOrange)
//                .padding(.horizontal, 28)
//                .frame(maxWidth: .infinity, alignment: .leading)
            
            AsyncImage(url: URL(string: image)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 360, height: 178)
                    .clipShape(UnevenRoundedRectangle(
                        topLeadingRadius: Values.cornerRadius,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: Values.cornerRadius))
                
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
            
            UnevenRoundedRectangle(
                topLeadingRadius: 0,
                bottomLeadingRadius: Values.cornerRadius,
                bottomTrailingRadius: Values.cornerRadius,
                topTrailingRadius: 0)
            .padding(.top, -8)
            .frame(width: 360, height: 33)
            .foregroundStyle(LinearGradient(gradient: gradient, startPoint: .top, endPoint: .bottom))
            .overlay {
                Text(text).lineLimit(2).truncationMode(.tail)
                    .padding(.leading)
                    .padding(.bottom, 10)
                    .font(.caption)
                    .foregroundStyle(.white)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.bottom, Values.minorPadding)
    }
}

#Preview {
    CardView(image: "", text: "")
}
