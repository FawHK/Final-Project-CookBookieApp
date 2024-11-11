//
//  TabBarVisibilty .swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 11.11.24.
//

import SwiftUI

struct TabBarHiddenKey: EnvironmentKey {
    static let defaultValue: Binding<Bool>? = nil
}

extension EnvironmentValues {
    var isTabBarHidden: Binding<Bool>? {
        get { self[TabBarHiddenKey.self] }
        set { self[TabBarHiddenKey.self] = newValue }
    }
}
