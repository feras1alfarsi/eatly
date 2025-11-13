//
//  RecipeDetailView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/4.
//

import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    @EnvironmentObject var router: AppRouter
    @EnvironmentObject var favoritesManager: FavoritesManager
    @State private var shouldAnimateFavorite = false
    
    private enum Layout {
        static let headerHeight: CGFloat = 320
        static let cardCornerRadius: CGFloat = 16
        static let cardShadowRadius: CGFloat = 8
        static let sectionSpacing: CGFloat = 24
        static let metricSpacing: CGFloat = 32
        static let nutritionSpacing: CGFloat = 48
        static let contentHorizontalPadding: CGFloat = 16
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 0) {
                headerImage
                VStack(spacing: Layout.sectionSpacing) {
                    infoCard
                    nutritionRow
                    contentSections
                }
                .padding(.horizontal, Layout.contentHorizontalPadding)
                .padding(.top, -80)
                .padding(.bottom)
            }
        }
        .ignoresSafeArea(edges: .top)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbar { ToolbarItem(placement: .navigationBarTrailing) { favoriteButton }
        }
    }
}

// MARK: - Subviews
private extension RecipeDetailView {
    var headerImage: some View {
        Image(recipe.imageName)
            .resizable()
            .scaledToFill()
            .frame(height: Layout.headerHeight)
            .frame(maxWidth: .infinity)
            .clipped()
            .overlay(
                LinearGradient(
                    colors: [Color.black.opacity(0.0), Color.black.opacity(0.2)],
                    startPoint: .center, endPoint: .bottom
                )
            )
            .accessibilityHidden(true)
    }
    
    var favoriteButton: some View {
        Button(action: {
            favoritesManager.toggleFavorite(recipe)
            shouldAnimateFavorite.toggle()
        }) {(favoritesManager.isFavorite(recipe) ? SFSymbol.heartFill : SFSymbol.heart)
            .foregroundStyle(.primary100)
            .font(.system(size: 20, weight: .semibold))
            .contentShape(Rectangle())
            .accessibilityLabel(favoritesManager.isFavorite(recipe) ? "إزالة من المفضلة" : "إضافة إلى المفضلة")
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: favoritesManager.isFavorite(recipe))
    }
    
    var infoCard: some View {
        VStack(spacing: 16) {
            Text(recipe.title)
                .font(.system(size: 18, weight: .semibold))
                .multilineTextAlignment(.center)
                .foregroundStyle(.appDarkGray)
                .accessibilityAddTraits(.isHeader)
            
            HStack(spacing: Layout.metricSpacing) {
                MetricItem(
                    icon: AnyView(
                        SFSymbol.clock
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(.appDarkGray)),
                    topText: "\(recipe.time)",
                    bottomText: "دقيقة"
                )
                
                MetricItem(
                    icon: AnyView(
                        Image(.caloriesIcon)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .clipped()),
                    topText: "\(recipe.calories)",
                    bottomText: "سعره"
                )
                
                MetricItem(
                    icon: AnyView(
                        SFSymbol.person
                            .font(.system(size: 20, weight: .medium))
                            .padding(.bottom, 2)
                            .foregroundColor(.appDarkGray)),
                    singleLine: "شخص واحد"
                )
            }
            .padding(.horizontal, 24)
        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: Layout.cardCornerRadius, style: .continuous))
        .shadow(color: .primary100.opacity(0.25), radius: Layout.cardShadowRadius, y: 4)
        .accessibilityElement(children: .contain)
    }
    
    var nutritionRow: some View {
        HStack(spacing: Layout.nutritionSpacing) {
            NutritionCircle(label: "كربوهيدرات", value: Int(recipe.carbs))
            NutritionCircle(label: "بروتين", value: Int(recipe.protein))
            NutritionCircle(label: "دهون", value: Int(recipe.fat))
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .contain)
    }
    
    var contentSections: some View {
        VStack(alignment: .leading, spacing: 32) {
            IngredientsSection(items: recipe.ingredients)
            StepsSection(steps: recipe.steps)
            
            PrimaryButton(title: "تم الإنتهاء من الوصفة") {
                router.navigatTo(.enjoyMeal)
            }
            .padding(.horizontal, 32)
            .accessibilityHint("الانتقال إلى شاشة " + "استمتع بوجبتك")
        }
        .padding(.horizontal, 8)
    }
}

// MARK: - Building Blocks

private struct MetricItem: View {
    let icon: AnyView
    var topText: String? = nil
    var bottomText: String? = nil
    var singleLine: String? = nil
    
    init(icon: AnyView, topText: String, bottomText: String) {
        self.icon = icon
        self.topText = topText
        self.bottomText = bottomText
    }
    
    init(icon: AnyView, singleLine: String) {
        self.icon = icon
        self.singleLine = singleLine
    }
    
    var body: some View {
        VStack(spacing: 6) {
            icon
            if let singleLine {
                Text(singleLine)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.appDarkGray)
            } else {
                HStack(alignment: .lastTextBaseline, spacing: 4) {
                    Text(topText ?? "-")
                        .font(.system(size: 13, weight: .medium))
                    Text(bottomText ?? "")
                        .font(.system(size: 13, weight: .regular))
                }
                .foregroundColor(.appDarkGray)
            }
        }
    }
}

private struct IngredientsSection: View {
    let items: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "المكونات")
            ForEach(items, id: \.self) { item in
                Text("\(item) •")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.appDarkGray)
                    .accessibilityLabel(item)
            }
        }
    }
}

private struct StepsSection: View {
    let steps: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "طريقة التحضير")
            ForEach(Array(steps.enumerated()), id: \.offset) { idx, step in
                Text("\(step) .\(idx + 1)")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.appDarkGray)
                    .accessibilityLabel("خطوة \(idx + 1): \(step)")
            }
        }
    }
}

private struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.system(size: 18, weight: .bold))
            .foregroundColor(.appDarkGray)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    let sampleRecipe = Recipe(
        category: .weightLoss,
        mealType: .breakfast,
        title: "شوفان بالفواكه",
        imageName: .sweetimg,
        ingredients: ["شوفان", "حليب", "عسل", "فراولة", "موز"],
        steps: ["سخن الحليب", "أضف الشوفان", "ضع العسل والفواكه", "اخلط وقدّم"],
        time: 15,
        calories: 375,
        carbs: 30,
        protein: 32,
        fat: 18
    )
    
    NavigationStack {
        RecipeDetailView(recipe: sampleRecipe)
            .environmentObject(FavoritesManager())
    }
}
