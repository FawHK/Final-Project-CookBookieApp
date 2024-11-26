//
//  NutritionTab.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 25.11.24.
//

import SwiftUI

struct NutritionTab: View {
    let recipe: Recipe
    
    // Extract nutrition values from summary
    private var nutritionInfo: (calories: Int?, protein: Int?, fat: Int?) {
        guard let summary = recipe.summary else { return (nil, nil, nil) }
        
        // Updated regex patterns
        if let caloriesMatch = summary.range(of: "total of <b>(\\d+) calories</b>", options: .regularExpression),
           let proteinMatch = summary.range(of: "<b>(\\d+)g of protein</b>", options: .regularExpression),
           let fatMatch = summary.range(of: "<b>(\\d+)g of fat</b>", options: .regularExpression) {
            
            let calories = Int(summary[caloriesMatch].replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression))
            let protein = Int(summary[proteinMatch].replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression))
            let fat = Int(summary[fatMatch].replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression))
            
            return (calories, protein, fat)
        }
        
        return (nil, nil, nil)
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                // Basic Recipe Information
                Group {
                    if let servings = recipe.servings {
                        InfoRow(title: "Servings", value: "\(servings)")
                    }
                    if let readyIn = recipe.readyInMinutes {
                        InfoRow(title: "Ready in", value: "\(readyIn) minutes")
                    }
                    if let healthScore = recipe.healthScore {
                        InfoRow(title: "Health Score", value: "\(healthScore)/100")
                    }
                }
                
                // Dietary Information
                VStack(spacing: 8) {
                    Text("Dietary Information")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                        .foregroundStyle(.white)
                        .padding(.top)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Group {
                        if recipe.vegetarian {
                            Text("• Vegetarian")
                        }
                        if recipe.vegan {
                            Text("• Vegan")
                        }
                        if recipe.glutenFree {
                            Text("• Gluten Free")
                        }
                        if recipe.dairyFree {
                            Text("• Dairy Free")
                        }
                    }
                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                // Nutrition Information from Summary
                let info = nutritionInfo
                if let calories = info.calories,
                   let protein = info.protein,
                   let fat = info.fat {  // Only show if ALL values are present
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Nutrition Information")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                            .foregroundStyle(.white)
                            .padding(.top)
                        
                        InfoRow(title: "Calories", value: "\(calories) kcal")
                        InfoRow(title: "Protein", value: "\(protein)g")
                        InfoRow(title: "Fat", value: "\(fat)g")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Nutrition Information")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 4))
                            .foregroundStyle(.white)
                            .padding(.top)
                        
                        
                        Text("No nutrition information available")
                            .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.top)
            .padding(.horizontal)
        }
    }
}
