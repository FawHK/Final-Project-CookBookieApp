//
//  OverviewTab.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 25.11.24.
//

import SwiftUI

struct OverviewTab: View {
    let recipe: Recipe
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: Values.minorPadding) {
                HStack {
                    Text("Meal Type: ")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                    Text(recipe.mealType)
                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                    Spacer()
                }
                
                HStack {
                    Text("Ready in: ")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                    Text("\(recipe.readyInMinutes ?? 0) min.")
                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                    Spacer()
                }
                
                VStack {
                    let dishTypes = recipe.dishTypes
                    Text("Dish Type: ")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    ForEach(dishTypes ?? [""], id: \.self) { dish in
                        Text("• \(dish)".capitalized)
                            .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    
                }
                
                
                VStack(spacing: 8) {
                    Text("Ingredients: ")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    if let ingredients = recipe.extendedIngredients {
                        let uniqueIngredients = Dictionary(grouping: ingredients, by: { $0.id }).compactMap { $0.value.first }
                        ForEach(Array(uniqueIngredients.enumerated()).sorted(by: { $0.element.nameClean ?? "" < $1.element.nameClean ?? "" }), id: \.offset) { _, ingredient in
                            Text("• \(ingredient.nameClean?.capitalized ?? "")")
                                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                }
                HStack {
                    Text("More Info's? ")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                    
                    if let sourceURL = recipe.spoonacularSourceUrl,
                       let url = URL(string: sourceURL) {
                        Link(destination: url) {
                            Text("Click Here")
                                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                                .foregroundStyle(.primaryOrange)
                                .underline(color: .primaryOrange)
                        }
                    }
                }
                .padding()
            }
            .foregroundStyle(.white)
            .padding(.top)
            .padding(.horizontal)
        }
    }
}
