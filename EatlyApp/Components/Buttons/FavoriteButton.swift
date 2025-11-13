//
//  FavoriteButton.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/4.
//

import SwiftUI

struct FavoriteButton: View {
    @EnvironmentObject var favoritesManager: FavoritesManager
    var recipe: Recipe
    
    var body: some View {
        Button(action: {
            favoritesManager.toggleFavorite(recipe)
        }) {(favoritesManager.isFavorite(recipe) ? SFSymbol.heartFill : SFSymbol.heart)
            .foregroundColor(.primary100)
            .font(.system(size: 20, weight: .medium))
            .frame(width: 24, height: 24)
            .padding(8)
            .background(.thickMaterial)
            .clipShape(Circle())
            .shadow(color: .appDarkGray.opacity(0.2), radius: 2)
        }
        .buttonStyle(.plain)
    }
}
