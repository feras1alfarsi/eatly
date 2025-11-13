//
//  MainView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/6.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var router: AppRouter
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    var body: some View {
        NavigationStack(path: $router.path) {
            BrowseView()
                .navigationDestination(for: Routes.self) { route in
                    switch route {
                    case .favorites:
                        FavoritesView()
                            .environmentObject(favoritesManager)
                    case .category(let category):
                        CategoryRecipesView(category: category)
                            .environmentObject(favoritesManager)
                    case .recipe(let recipe):
                        RecipeDetailView(recipe: recipe)
                            .environmentObject(favoritesManager)
                    case .enjoyMeal:
                        EnjoyMealView()
                    }
                }
        }
    }
}

#Preview {
    MainView()
        .environmentObject(FavoritesManager())
        .environmentObject(AppRouter())
}
