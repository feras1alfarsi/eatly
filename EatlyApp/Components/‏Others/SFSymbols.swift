//
//  SFSymbols.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/3.
//

import SwiftUI

enum SFSymbol: String, View {
    case heart = "heart"
    case heartFill = "heart.fill"
    case heartSlash = "heart.slash"
    case clock = "clock"
    case person = "person"
    case person2 = "person.2"
    case magnifyingglass = "magnifyingglass"
    case tray = "tray"
    
    var body: some View {
        Image(systemName: rawValue)
    }
}
