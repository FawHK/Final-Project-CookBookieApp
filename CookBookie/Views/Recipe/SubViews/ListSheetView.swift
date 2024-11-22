//
//  ListSheetView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 12.11.24.
//

import SwiftUI

struct ListSheetView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    let recipe: Recipe
    
    @State private var input: String = ""
    
    @Binding var showSheet: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 10) {
                    TextFieldView(header: "Title", title: "", showMagnifier: false, magnifierAction: {}, input: $input)
                    
                    ScrollView(showsIndicators: false) {
                        if let list = recipe.extendedIngredients {
                            let uniqueIngredients = Dictionary(grouping: list, by: { $0.id }).compactMap { $0.value.first }
                            ForEach(Array(uniqueIngredients.enumerated()).sorted(by: { $0.element.nameClean ?? "" < $1.element.nameClean ?? "" }), id: \.offset) { _, ingredient in
                                Text("• \(ingredient.nameClean?.capitalized ?? "")")
                                    .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize + 4))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.bottom, Values.minorPadding - 6)
                            }
                        }
                    }
                    .padding()
                    .background(.secondaryBackground)
                    .frame(width: 360)
                    .clipShape(RoundedRectangle(cornerRadius: Values.cornerRadius))
                    .overlay {
                        RoundedRectangle(cornerRadius: Values.cornerRadius)
                            .stroke(.primaryOrange)
                    }
                    
                    Spacer()
                    
                    PrimaryButton(title: "Save", backgroundColor: .primaryOrange, action: saveList)
                }
                .padding()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button {
                            showSheet.toggle()
                        } label: {
                            Image(systemName: "xmark.circle")
                                .tint(.red)
                        }
                    }
                    ToolbarItem(placement: .principal) {
                        Text("Recipe Ingredients List")
                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 6))
                            .foregroundStyle(.white)
                    }
                }
                .onAppear {
                    input = recipe.title
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    // MARK: - Functions
    
    private func saveList() {
        shoppingListViewModel.setList(recipe)
        showSheet = false
    }
}

#Preview {
    ListSheetView(recipe: Recipe(vegetarian: false, vegan: false, glutenFree: false, dairyFree: false, veryHealthy: false, cheap: false, veryPopular: false, sustainable: false, lowFodmap: false, weightWatcherSmartPoints: 1, gaps: "", aggregateLikes: 2, healthScore: 3, pricePerServing: 2.3, extendedIngredients: [ExtendedIngredient(id: 1, aisle: "sdsd", image: "https://img.spoonacular.com/recipes/651437-556x370.jpg", name: "sdsd", nameClean: "sdasd", original: "sdasd", originalName: "sdsd", amount: 2.3, unit: "sdsd", measures: Measures(us: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sds"), metric: Metric(amount: 2.3, unitShort: "sdsd", unitLong: "sdsd")))], id: 2, title: "sdsd", readyInMinutes: 23, servings: 23, sourceURL: "sdsd", image: "sdsd", nutrition: Nutrition(ingredients: [NutritionIngredient(id: 2, name: "sdsd", amount: 2.3, unit: "sdsd")], caloricBreakdown: CaloricBreakdown(percentProtein: 2.3, percentFat: 4.2, percentCarbs: 4.2), weightPerServing: WeightPerServing(amount: 2, unit: "g")), summary: "sdsd", dishTypes: ["sds"], diets: ["sdsd"], instructions: "sdsd", analyzedInstructions: [AnalyzedInstruction(name: "sds", steps: [Step(number: 2, step: "sdsd", ingredients: [StepIngredient(id: 1, name: "sdsd", image: "sdsd")], equipment: [Equipment(id: 2, name: "sdsd", image: "sdsd")])])], spoonacularScore: 2.3, spoonacularSourceURL: "sdsdsd"), showSheet: .constant(true))
        .environmentObject(ShoppingListViewModel())
        .environmentObject(UserViewModel())
}
