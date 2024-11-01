//
//  RecipeListView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import SwiftUI

struct RecipeListView: View {
    
    // MARK: - Properties
    
//    @EnvironmentObject var recipeViewModel: RandomRecipeViewModel
    
    @State private var randomRecipes: [Recipe] = []
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            Color.primaryBackground
                .ignoresSafeArea()
            VStack {
                ScrollView {
                    ForEach(randomRecipes) { recipe in
                        VStack {
                            Text("More Details")
                                .font(.caption)
                                .foregroundStyle(.primaryOrange)
                                .padding(.horizontal, 28)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            CardView(image: recipe.image ?? "", text: recipe.title)
                            
                            AsyncImage(url: URL(string: recipe.image ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 360, height: 178)
                                    .clipShape(UnevenRoundedRectangle(
                                        topLeadingRadius: 16,
                                        bottomLeadingRadius: 0,
                                        bottomTrailingRadius: 0,
                                        topTrailingRadius: 16))
                                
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
                                bottomLeadingRadius: 16,
                                bottomTrailingRadius: 16,
                                topTrailingRadius: 0)
                            .padding(.top, -8)
                            .frame(width: 360, height: 33)
                            .foregroundStyle(LinearGradient(gradient: gradient, startPoint: .top, endPoint: .bottom))
                            .overlay {
                                Text(recipe.title).lineLimit(2).truncationMode(.tail)
                                    .padding(.leading)
                                    .padding(.bottom, 10)
                                    .font(.caption)
                                    .foregroundStyle(.white)
                                    .bold()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            

                        }
                        .padding(.bottom, 16)
                    }
                }
            }
        }
        .task {
            fetchRecipesFromJSON()
        }
    }
    
    // MARK: - Functions
    
    
    private func fetchRecipesFromJSON() {
        guard let path = Bundle.main.path(forResource: "RecipeJSON", ofType: "json") else {
            print("File doesn't exist")
            return
        }
        do {
            let data = try Data(contentsOf: URL(filePath: path))
            let recipes = try JSONDecoder().decode(RecipeResponse.self, from: data)

            self.randomRecipes = recipes.recipes
        } catch {
            print("Error \(error)")
            return
        }
    }
}

#Preview {
    RecipeListView()
//        .environmentObject(RandomRecipeViewModel())
}
