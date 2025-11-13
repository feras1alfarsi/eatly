//
//  VerticalRecipeCard.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/4.
//

import SwiftUI

struct VerticalRecipeCard: View {
    var recipe: Recipe
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                Image(recipe.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 212, height: 160)
                    .clipped()
                
                FavoriteButton(recipe: recipe)
                    .padding(8)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(recipe.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.appDarkGray)
                
                HStack(alignment: .bottom, spacing: 8) {
                    Image(.caloriesIcon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 14)
                        .clipped()
                    
                    HStack(alignment: .bottom, spacing: 4) {
                        Text("\(recipe.calories)")
                            .font(.system(size: 14, weight: .bold))
                        Text("سعرة حرارية")
                            .font(.system(size: 13, weight: .regular))
                    }
                    .foregroundColor(.appDarkGray)
                }
            }
            .padding(8)
        }
        .background(.primary100.opacity(0.05))
        .cornerRadius(16)
        .frame(width: 212, height: 224)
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
    
    VerticalRecipeCard(recipe: sampleRecipe)
        .environmentObject(FavoritesManager())
}
