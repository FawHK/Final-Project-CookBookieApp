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
    
    

    // MARK: - init
    
    init() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.white]
    }
    
    // MARK: - Body
    
    
    var body: some View {
       
        HStack {
            VStack(alignment: .leading, spacing: 20 ) {
                Text(userViewModel.user?.userName ?? "No Name")
                    .font(.system(size: 24))
                    .bold()
                    .fontDesign(.rounded)
                    .foregroundStyle(.white)
                
                Text(userViewModel.user?.email ?? "No Email")
                    .foregroundStyle(.white)
            }
            
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Button {
                showSheet.toggle()
            } label: {
                Image(systemName: "pencil.line")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .tint(.primaryOrange)
            }
            
        }
        .padding()
        .sheet(isPresented: $showSheet) {
            ProfileEditView(showSheet: $showSheet)
                .presentationDetents([.medium, .large])
        }
        .environmentObject(userViewModel)
    }
}

#Preview {
    ProfileView()
        .environmentObject(UserViewModel())
}
