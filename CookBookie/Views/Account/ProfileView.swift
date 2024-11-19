//
//  ProfileView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 31.10.24.
//

import SwiftUI

struct ProfileView: View {
    
    // MARK: - Properties
    
    @EnvironmentObject var userViewModel: UserViewModel
    
    @State private var showSheet = false
    
    
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 20 ) {
                Text(userViewModel.user?.userName ?? "Guest")
                    .font(.custom(CustomFont.clashSemiBold, size: Values.mediumTextSize))
                    .foregroundStyle(.white)
                
                Text(userViewModel.user?.email ?? "No registered Email")
                    .font(.custom(CustomFont.clashRegular, size: Values.minimumTextSize + 6))
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            if userViewModel.user?.email != nil {
                Button {
                    showSheet.toggle()
                } label: {
                    Image(systemName: "pencil.line")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .tint(.primaryOrange)
                }
            }
            
            
        }
        .padding()
        .sheet(isPresented: $showSheet) {
            ProfileEditView(showSheet: $showSheet)
                .presentationDetents([.medium, .large])
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(UserViewModel())
}
