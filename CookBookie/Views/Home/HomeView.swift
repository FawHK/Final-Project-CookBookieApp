//
//  HomeView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
//    @EnvironmentObject var recipeViewModel: RandomRecipeViewModel
    
    var gradient = Gradient(colors: [.customRed, .primaryOrange])
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                VStack(spacing: 100) {
                    Text("Hello, \(userViewModel.user?.userName ?? "")")
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                        .bold()
                    
                    NavigationLink {
                        RecipeListView()
                    } label: {
                        CardView(image: homeCardImage, text: "Recipe Finder")
                    }
                    
                    
                    Spacer()
                }
            }
        }
        .tint(.primaryOrange)
    }
}

#Preview {
    HomeView()
//        .environmentObject(RandomRecipeViewModel())
        .environmentObject(UserViewModel())
}
