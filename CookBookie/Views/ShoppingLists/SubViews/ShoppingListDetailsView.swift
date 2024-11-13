//
//  ShoppingListDetailsView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 13.11.24.
//

import SwiftUI

struct ShoppingListDetailsView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    let list: FireList
    
    @State private var isIngredientSelected: Bool = false
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack {
                    ScrollView(showsIndicators: false) {
                        let ingredients = list.ingredients
                        let filteredIngredients = Dictionary(grouping: ingredients, by: { $0.id }).compactMap { $0.value.first }
                        ForEach(Array(filteredIngredients.enumerated()).sorted(by: { $0.element.name ?? "" < $1.element.name ?? "" }), id: \.offset) { _, ingredient in
                            HStack {
                                if !shoppingListViewModel.isIngredientSelected(ingredient) {
                                    Text(ingredient.name?.capitalized ?? "")
                                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                                        .foregroundStyle(.white)
                                        .padding(.bottom)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                } else {
                                    Text(ingredient.name?.capitalized ?? "")
                                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                                        .strikethrough()
                                        .foregroundStyle(.customRed)
                                        .padding(.bottom)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                                
                                Button {
                                    shoppingListViewModel.toggleIngredientSelection(for: ingredient)
                                } label: {
                                    Image(systemName: shoppingListViewModel.isIngredientSelected(ingredient) ? "plus.square" : "minus.square")
                                        .tint(shoppingListViewModel.isIngredientSelected(ingredient) ? .customRed : .primaryOrange)
                                        .padding(.bottom)
                                }
                            }
                        }
                    }
                    Spacer()
                }
                .padding()
                .frame(maxHeight: .infinity)
                .background(.secondaryBackground)
                .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                .overlay {
                    RoundedRectangle(cornerRadius: Values.cornerRadius)
                        .stroke(.primaryOrange)
                }
                .padding()
                .padding(.bottom, 80)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text(list.title ?? "")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                            .foregroundStyle(.white)
                    }
                }
            }
        }
    }
}

#Preview {
    ShoppingListDetailsView(list: FireList(userId: "", ingredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], addedOn: Date()))
        .environmentObject(ShoppingListViewModel())
}
