//
//  FavoriteView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 07.11.24.
//

import SwiftUI

struct FavouriteView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    
    let recipe: Recipe
    
    @Binding var selectedRecipe: FireRecipe
    @Binding var isDeleting: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            FavouriteImageView(image: recipe.image ?? "")
            
            HStack {
                Text(shortenTitle(recipe.title, length: 20))
                    .padding()
                    .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(height: 80)
                
                if !isDeleting {
                    Image("arrow")
                        .padding(.trailing)
                } else {
                    Image(systemName: favouritesViewModel.isRecipeSelected(selectedRecipe) ? "checkmark.square.fill" : "square")
                        .tint(.white)
                        .padding()
                        .onTapGesture {
                            favouritesViewModel.toggleSelection(for: selectedRecipe)
                        }
                }
            }
            .background(.primaryOrange.opacity(0.7))
            .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
            .onLongPressGesture(minimumDuration: 1.0) {
                withAnimation(.easeInOut) {
                    isDeleting.toggle()
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    // MARK: - Functions
    
    private func shortenTitle(_ title: String, length: Int) -> String {
        if title.count > length {
            let index = title.index(title.startIndex, offsetBy: length)
            return "\(title[..<index])..."
        } else {
            return title
        }
    }
}
