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
    let showMagnifier: Bool
    let magnifierAction: (() -> Void)?
    
    @FocusState private var isEditing: Bool
    
    @Binding var input: String
    
    
    
    // MARK: - Body
    
    var body: some View {
        
        VStack {
            Text(header)
                .padding(.leading, 36)
                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack {
                TextField(title, text: $input)
                    .padding()
                    .foregroundStyle(.white)
                    .frame(height: 50)
                
            
                if !input.isEmpty {
                    Button {
                        input = ""
                    } label: {
                        Image(systemName: "xmark.circle")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(.white)
                            .padding(.trailing)
                    }
                }
                
                if showMagnifier {
                    Button {
                        magnifierAction?()
                    } label: {
                        Image("MagnifierGlass")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .colorMultiply(.primaryOrange)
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
    TextFieldView(header: "", title: "", showMagnifier: true, magnifierAction: {}, input: .constant(""))
}
