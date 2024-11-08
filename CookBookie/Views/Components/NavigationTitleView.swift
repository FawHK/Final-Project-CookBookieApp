//
//  NavigationTitleView.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 08.11.24.
//

import SwiftUI

struct NavigationTitleView: View {
    
    let title: String
    
    var body: some View {
        NavigationStack {
            VStack {
            }
//            .navigationTitle(
//                Text(title)
//                    .font(.system(size: Values.minimumTextSize))
//                    .frame(maxWidth: .infinity, alignment: .center)
//            )
        }
    }
}

#Preview {
    NavigationTitleView(title: "")
}
