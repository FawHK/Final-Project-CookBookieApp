//
//  HomeView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    
    
    @EnvironmentObject private var randomRecipeViewModel: RecipeViewModel
    @EnvironmentObject private var userViewModel: UserViewModel
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                VStack {
                    Text("Hello, \(userViewModel.user?.userName ?? "Guest")")
                        .font(.custom(CustomFont.clashMedium, size: Values.mediumTextSize))
                        .foregroundStyle(.white)
                        .padding(.bottom, 50)
                    
                    NavigationLink {
                        RecipeListView()
                    } label: {
                        CardView(image: "https://static.seekingalpha.com/cdn/s3/uploads/getty_images/1125612329/image_1125612329.jpg?io=getty-c-crop-16-9", text: "Recipe Finder")
                    }
                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("CookBookie")
                        .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize))
                        .fontWeight(.heavy)
                        .foregroundStyle(LinearGradient(gradient: gradient, startPoint: .top, endPoint: .bottom))
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(.primaryOrange)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    HomeView()
        .environmentObject(RecipeViewModel())
        .environmentObject(UserViewModel())
        .environmentObject(FavoritesViewModel())
}
