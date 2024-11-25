//
//  RecipeDetailsView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 03.11.24.
//

import SwiftUI
import SDWebImageSwiftUI

struct RecipeDetailsView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var favouritesViewModel: FavouritesViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    @EnvironmentObject private var userViewModel: UserViewModel
    
    @Environment(\.isTabBarHidden) private var isTabBarHidden: Binding<Bool>?
    
    let recipe: Recipe
    
    @State private var showSheet: Bool = false
    @State private var selectedTab = 0
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ImageView(image: recipe.image ?? "")
                        .overlay(
                            HStack {
                                if userViewModel.user?.email == nil {
                                    CircleButton(icon: favouritesViewModel.isRecipeFavrorised(recipe) ? "HeartFill" : "Heart", action: favoriseRecipe)
                                } else {
                                    CircleButton(icon: "AddList") { showSheet.toggle() }
                                    
                                    CircleButton(icon: favouritesViewModel.isRecipeFavrorised(recipe) ? "HeartFill" : "Heart", action: favoriseRecipe)
                                }
                            }
                                .padding(.trailing, Values.minorPadding - 6)
                                .padding(.top, Values.minorPadding - 6),
                            alignment: .topTrailing
                        )
                    
                    
                    Text(recipe.title)
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize))
                        .foregroundStyle(.white)
                        .padding(.horizontal, Values.minorPadding + 4)
                        .padding(.top, Values.minorPadding + 4)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                    
                    HStack(spacing: 36) {
                        TabButton(title: "Overview", isSelected: selectedTab == 0) {
                            selectedTab = 0
                        }
                        TabButton(title: "Nutrition", isSelected: selectedTab == 1) {
                            selectedTab = 1
                        }
                        TabButton(title: "Instructions", isSelected: selectedTab == 2) {
                            selectedTab = 2
                        }
                    }
                    .padding(.top)
                    
                    TabView(selection: $selectedTab) {
                        OverviewTab(recipe: recipe)
                            .tag(0)
                        
                        NutritionTab(recipe: recipe)
                            .tag(1)
                        
                        InstructionsTab(instructions: recipe.instructions, analyzedInstructions: recipe.analyzedInstructions)
                            .tag(2)
                        
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Details")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize + 4))
                        .foregroundStyle(.white)
                }
            }
            .sheet(isPresented: $showSheet) {
                ListSheetView(recipe: recipe, showSheet: $showSheet)
                    .presentationDetents([.medium, .large])
            }
            
        }
        .onAppear {
            isTabBarHidden?.wrappedValue = true
        }
        .onDisappear {
            withAnimation(.easeOut(duration: 0.2)) {
                isTabBarHidden?.wrappedValue = false
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Functions
    
    private func favoriseRecipe() {
        favouritesViewModel.addRecipeAsFav(recipe)
    }
    
    private func saveList() {
        shoppingListViewModel.setList(recipe)
    }
}
