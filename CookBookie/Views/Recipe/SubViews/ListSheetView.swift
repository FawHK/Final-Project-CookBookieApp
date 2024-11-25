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
