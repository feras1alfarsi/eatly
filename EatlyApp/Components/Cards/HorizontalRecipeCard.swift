//
//  HorizontalRecipeCard.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct HorizontalRecipeCard: View {
    let recipe: Recipe
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .cornerRadius(16)
                .clipped()
            
            VStack(alignment: .leading, spacing: 8) {
                Text(recipe.category.title)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.appDarkGray)
                
                Text(recipe.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.appDarkGray)
                
                HStack(alignment: .bottom, spacing: 8) {
                    Image(.caloriesIcon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16)
                        .clipped()
                    
                    HStack(alignment: .bottom, spacing: 4) {
                        Text("\(recipe.calories)")
                            .font(.system(size: 14, weight: .bold))
                        Text("سعرة حرارية")
                            .font(.system(size: 12, weight: .regular))
                    }
                    .foregroundColor(.appDarkGray)
                }
            }
            Spacer()
            FavoriteButton(recipe: recipe)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .background(.primary100.opacity(0.05))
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
    
    HorizontalRecipeCard(recipe: sampleRecipe)
        .environmentObject(FavoritesManager())
}
