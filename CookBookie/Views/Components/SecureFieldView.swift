//
//  SecureFieldView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 05.11.24.
//

import SwiftUI

struct SecureFieldView: View {
    
    // MARK: - Properties
    
    let header: String
    let title: String
    
    @State private var isSecured: Bool = true
    
    @Binding var input: String
    
    @FocusState private var isEditing: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        VStack {
            Text(header)
                .padding(.leading, 36)
                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack {
                if isSecured {
                    SecureField(title, text: $input)
                        .padding()
                        .foregroundStyle(.white)
                        .frame(height: 50)
                } else {
                    TextField(title, text: $input)
                        .padding()
                        .foregroundStyle(.white)
                        .frame(height: 50)
                }
                
                if !input.isEmpty {
                    Button {
                        input = ""
                    } label: {
                        Image(systemName: "xmark.circle")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(.white)
                            .padding(.trailing, 10)
                        
                    }
                    
                    Button {
                        isSecured.toggle()
                    } label: {
                        Image(systemName: isSecured ? "eye" : "eye.slash")
                            .resizable()
                            .frame(width: 16, height: 12)
                            .foregroundStyle(.white)
                            .padding(.trailing)
                    }
                }
            }
            .overlay {
                RoundedRectangle(cornerRadius: Values.cornerRadius)
                    .stroke(isEditing ? .primaryOrange : .white.opacity(0.5))
            }
            .focused($isEditing)
            .frame(width: 360, height: 50)
        }
    }
}

#Preview {
    SecureFieldView(header: "", title: "", input: .constant(""))
}
