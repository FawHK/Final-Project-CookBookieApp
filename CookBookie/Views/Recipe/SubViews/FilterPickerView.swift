//
//  FilterPickerView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 15.11.24.
//

import SwiftUI

struct FilterPickerView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var recipeViewModel: RecipeViewModel
    
    @Binding var selectedFilter: SearchFilter
    
    
    
    // MARK: - Body
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(SearchFilter.allCases) { filter in
                    Text(filter.name)
                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                        .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .background(selectedFilter == filter ? .primaryOrange : .clear)
                        .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                        .overlay(
                            RoundedRectangle(cornerRadius: Values.cornerRadius)
                                .stroke(.white.opacity(0.5), lineWidth: selectedFilter == filter ? 0 : 1)
                        )
                        .tag(filter)
                        .onTapGesture {
                            selectedFilter = filter
                            recipeViewModel.fetchRecipes()
                        }
                }
            }
            .padding()
        }
        .padding(.horizontal, 4)
    }
}

#Preview {
    FilterPickerView(selectedFilter: .constant(.all))
        .environmentObject(RecipeViewModel())
}
