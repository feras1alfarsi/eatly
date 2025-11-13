//
//  CategoryRecipesView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/6.
//

import SwiftUI

struct CategoryRecipesView: View {
    var category: CategoryModel
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    private var sections: [(mealType: MealModel, recipes: [Recipe])] {
        [
            (.breakfast, RecipeData.recipes(for: category, mealType: .breakfast)),
            (.mainDish,  RecipeData.recipes(for: category, mealType: .mainDish)),
            (.salad,     RecipeData.recipes(for: category, mealType: .salad))
        ]
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                ForEach(sections, id: \.mealType) { section in
                    HorizontalRecipeSection(mealType: section.mealType, recipes: section.recipes)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(category.navigationTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct HorizontalRecipeSection: View {
    let mealType: MealModel
    let recipes: [Recipe]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            MealTypeRow(type: mealType)
                .padding(.horizontal)
            
            if recipes.isEmpty {
                EmptyRecipesView()
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(recipes) { recipe in
                            NavigationLink(value: Routes.recipe(recipe)) {
                                VerticalRecipeCard(recipe: recipe)
                                    .accessibilityElement(children: .contain)
                                    .accessibilityLabel(recipe.title)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

private struct EmptyRecipesView: View {
    var body: some View {
        HStack(spacing: 8) {
            SFSymbol.tray
            Text("لا يوجد وصفات في هذا القسم")
                .font(.system(size: 16, weight: .regular))
                .foregroundStyle(.appDarkGray.opacity(0.6))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 8)
        .accessibilityLabel("No recipes available")
    }
}

#Preview {
    NavigationStack {
        CategoryRecipesView(category: .generalHealth)
            .environmentObject(FavoritesManager())
    }
}
