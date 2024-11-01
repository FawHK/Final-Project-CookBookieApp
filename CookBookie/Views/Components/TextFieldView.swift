//
//  TextFieldView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 01.11.24.
//

import SwiftUI

struct TextFieldView: View {
    
    // MARK: - Properties
    
    let header: String
    let title: String
    
    @FocusState private var isEditing: Bool
    
    @Binding var input: String
    
    // MARK: - Body
    
    var body: some View {
    
        VStack {
            Text(header)
                .padding(.leading, 36)
                .font(.system(size: 14))
                .bold()
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            TextField(title, text: $input)
                .padding()
                .foregroundStyle(.white)
                .frame(width: 360, height: 50)
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(isEditing ? .primaryOrange : .white.opacity(0.5))
                }
                .focused($isEditing)

               
        }
    }
}

#Preview {
    TextFieldView(header: "", title: "", input: .constant(""))
}
