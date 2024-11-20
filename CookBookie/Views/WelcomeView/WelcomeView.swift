//
//  WelcomeView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 15.11.24.
//

import SwiftUI

struct WelcomeView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject private var userViewModel: UserViewModel
    @EnvironmentObject private var favoritesViewModel: FavouritesViewModel
    @EnvironmentObject private var recipeViewModel: RecipeViewModel
    @EnvironmentObject private var shoppingListViewModel: ShoppingListViewModel
    
    @State private var beginAnimation: Bool = false
    @State private var startNavigation: Bool = false
    
    let customGradient = LinearGradient(gradient: Gradient(colors: [.customRed, .primaryOrange]), startPoint: .bottom, endPoint: .top)
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryBackground
                    .ignoresSafeArea()
                
                Circle()
                    .fill(customGradient)
                    .frame(width: 256, height: 256)
                    .blur(radius: 60)
                    .position(x: beginAnimation ? 320 : 80, y: 100)
                    .opacity(0.7)
                    .animation(.easeInOut(duration: 1), value: beginAnimation)
                Circle()
                
                    .fill(customGradient)
                    .frame(width: 256, height: 256)
                    .blur(radius: 120)
                    .opacity(0.7)
                    .animation(.easeInOut(duration: 1), value: beginAnimation)
                
                VStack {
                    Image("logo")
                        .resizable()
                        .frame(width: 160, height: 180)
                        .animation(.bouncy(duration: 1.5, extraBounce: 0.5), value: beginAnimation)
                    Text("CookBookie")
                        .font(.custom(CustomFont.clashBold, size: beginAnimation ? 30 : 20))
                        .foregroundStyle(.primaryOrange)
                        .animation(.bouncy(duration: 1.5, extraBounce: 0.5), value: beginAnimation)
                }
                .padding(.bottom, 50)
                
                Circle()
                    .fill(customGradient)
                    .frame(width: 256, height: 256)
                    .blur(radius: 60)
                    .position(x: beginAnimation ? 80 : 320, y: 650)
                    .opacity(0.7)
                    .animation(.easeInOut(duration: 1), value: beginAnimation)
                
//                VStack {
//                    Text("WELCOME TO")
//                        .font(.custom(CustomFont.clashSemiBold, size: 40))
//                        .foregroundColor(.white)
//                        .padding()
//                    Spacer()
//                }
            }
            .onAppear {
                withAnimation {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        beginAnimation.toggle()
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        startNavigation = true
                    }
                }
            }
            .navigationDestination(isPresented: $startNavigation) {
                if userViewModel.userIsLoggedIn {
                    NaviView()
                } else {
                    LoginView()
                }
            }
        }
        .tint(.primaryOrange)
    }
}

#Preview {
    WelcomeView()
        .environmentObject(UserViewModel())
        .environmentObject(FavouritesViewModel())
        .environmentObject(ShoppingListViewModel())
        .environmentObject(RecipeViewModel())
}
