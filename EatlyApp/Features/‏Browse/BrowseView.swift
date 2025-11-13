//
//  BrowseView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct BrowseView: View {
    @State private var searchText = ""
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    private let allRecipes = RecipeData.allRecipes
    private let suggestedRecipes = RecipeData.suggestedRecipes
    private var query: String { searchText.trimmedAndFolded }
    private var isSearching: Bool { !query.isEmpty }
    
    private var filteredRecipes: [Recipe] {
        guard isSearching else { return suggestedRecipes }
        return allRecipes.filter { recipe in
            let titleMatch = recipe.title.trimmedAndFolded.contains(query)
            let categoryMatch = recipe.category.title.trimmedAndFolded.contains(query)
            let caloriesMatch = String(recipe.calories).contains(query)
            
            return titleMatch || categoryMatch || caloriesMatch
        }
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader("الفئات")
                CategoryGrid()
                
                SectionHeader(isSearching ? "النتائج" : "المقترحات")
                if filteredRecipes.isEmpty {
                    EmptyResultsView()
                        .padding(.horizontal)
                } else {
                    RecipeList(recipes: filteredRecipes)
                        .padding(.horizontal)
                }
            }
            .padding(.bottom)
            .padding(.top)
        }
        .searchable(
            text: $searchText,
            placement: .navigationBarDrawer(displayMode: .automatic),
            prompt: "ابحث عن وصفة..."
        )
        .animation(.easeInOut(duration: 0.2), value: filteredRecipes.count)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(value: Routes.favorites) {
                    SFSymbol.heart
                        .foregroundStyle(.primary100)
                        .accessibilityLabel("المفضلة")
                }
            }
            
            ToolbarItem(placement: .principal) {
                Image(.eatlyIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 64, height: 44)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
        }
        .navigationTitle("وصفات صحية وشهية ✨")
        .navigationBarTitleDisplayMode(.automatic)
    }
}

// MARK: - Private components

private struct SectionHeader: View {
    let title: String
    init(_ title: String) { self.title = title }
    var body: some View {
        Text(title)
            .font(.system(size: 18, weight: .bold))
            .foregroundStyle(.appDarkGray)
            .padding(.horizontal)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct CategoryGrid: View {
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 4)
    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(CategoryModel.allCases) { category in
                NavigationLink(value: Routes.category(category)) {
                    CategoryCard(category: category)
                        .frame(maxWidth: .infinity)
                        .aspectRatio(1, contentMode: .fit)
                        .contentShape(Rectangle())
                        .accessibilityLabel(category.title)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
    }
}

private struct RecipeList: View {
    let recipes: [Recipe]
    var body: some View {
        VStack(spacing: 16) {
            ForEach(recipes) { recipe in
                NavigationLink(value: Routes.recipe(recipe)) {
                    LargeRecipeCard(recipe: recipe)
                        .contentShape(Rectangle())
                        .accessibilityElement(children: .contain)
                        .accessibilityLabel(recipe.title)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct EmptyResultsView: View {
    var body: some View {
        HStack(spacing: 8) {
            SFSymbol.magnifyingglass
            Text("لم يتم العثور على نتائج. جرّب كلمات أخرى أو عدد السعرات الحرارية 👀")
                .font(.system(size: 17, weight: .regular))
                .foregroundStyle(.appDarkGray.opacity(0.6))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        BrowseView()
            .environmentObject(FavoritesManager())
    }
}
