//
//  FavoritesManager.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/6.
//

import SwiftUI
import Combine

final class FavoritesManager: ObservableObject {
    @Published var favorites: [Recipe] = []
    
    func toggleFavorite(_ recipe: Recipe) {
        if isFavorite(recipe) {
            removeFavorite(recipe)
        } else {
            addFavorite(recipe)
        }
    }
    
    func isFavorite(_ recipe: Recipe) -> Bool {
        favorites.contains { $0.id == recipe.id }
    }
    
    private func addFavorite(_ recipe: Recipe) {
        favorites.append(recipe)
    }
    
    private func removeFavorite(_ recipe: Recipe) {
        favorites.removeAll { $0.id == recipe.id }
    }
}
