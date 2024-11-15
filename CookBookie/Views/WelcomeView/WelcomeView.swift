//
//  WelcomeView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 15.11.24.
//

import SwiftUI

struct WelcomeView: View {
    
    // MARK: - Properties
    
    @State private var beginAnimation: Bool = false
    
    let customGradient = LinearGradient(gradient: Gradient(colors: [.customRed, .primaryOrange]), startPoint: .bottom, endPoint: .top)
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            Color.primaryBackground
                .ignoresSafeArea()
            
            Circle()
                .fill(customGradient)
                .frame(width: 256, height: 256)
                .blur(radius: 60)
                .position(x: beginAnimation ? 320 : 84, y: 100)
                .opacity(0.7)
                .animation(.easeInOut(duration: 1), value: beginAnimation)
            
            Circle()
                .fill(customGradient)
                .frame(width: 256, height: 256)
                .blur(radius: 60)
                .position(x: beginAnimation ? 80 : 320, y: 650)
                .opacity(0.7)
                .animation(.easeInOut(duration: 1), value: beginAnimation)
            
            VStack {
                Text("WELCOME")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                withAnimation {
                    beginAnimation.toggle()
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
}
