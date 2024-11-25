//
//  InfoRow.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 25.11.24.
//

import SwiftUI

struct InfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize))
            Spacer()
            Text(value)
                .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
        }
        .foregroundStyle(.white)
    }
}
