//
//  FavoritesView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/6.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favoritesManager: FavoritesManager
    private var favorites: [Recipe] { favoritesManager.favorites }
    
    var body: some View {
        Group {
            if favorites.isEmpty {
                EmptyFavoritesView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 8) {
                        ForEach(favorites) { recipe in
                            NavigationLink(value: Routes.recipe(recipe)) {
                                HorizontalRecipeCard(recipe: recipe)
                                    .contentShape(Rectangle())
                                    .accessibilityElement(children: .contain)
                                    .accessibilityLabel(recipe.title)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
        .navigationTitle("مفضلاتي")
        .navigationBarTitleDisplayMode(.inline)
        .animation(.easeInOut(duration: 0.2), value: favorites.count)
    }
}

private struct EmptyFavoritesView: View {
    var body: some View {
        VStack(spacing: 16) {
            SFSymbol.heartSlash
                .font(.system(size: 112, weight: .medium))
                .foregroundStyle(.primary100.opacity(0.3))
                .accessibilityHidden(true)
            
            Text("لا توجد وصفات مفضلة بعد، تصفح الوصفات الآن ✨")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(24)
    }
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesManager())
}
