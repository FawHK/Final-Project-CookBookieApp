//
//  MenuView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 08.11.24.
//

import SwiftUI

struct MenuView: View {
    
    // MARK: - Properties
    
    @Binding var isDeleting: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        Menu {
            Button {
                isDeleting.toggle()
            } label: {
                Text("Edit")
            }
        } label: {
            Image(systemName: "ellipsis.circle")
                .resizable()
                .frame(width: 20, height: 20)
                .tint(.primaryOrange)
        }
    }
}
