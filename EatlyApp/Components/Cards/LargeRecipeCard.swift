//
//  LargeRecipeCard.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/4.
//

import SwiftUI

struct LargeRecipeCard: View {
    var recipe: Recipe
    @EnvironmentObject var favoritesManager: FavoritesManager
    
    var body: some View {
        ZStack(alignment: .top) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: 224)
                .overlay(
                    LinearGradient(
                        gradient: Gradient(
                            colors: [Color.black.opacity(0.8), Color.black.opacity(0.0)]),
                        startPoint: .top, endPoint: .bottom
                    )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .center) {
                    Text(recipe.category.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.appDarkGray)
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(.thickMaterial)
                        .clipShape(RoundedCorner(radius: 16, corners: [.topRight, .bottomRight]))
                        .shadow(radius: 4)
                    Spacer()
                    
                    FavoriteButton(recipe: recipe)
                        .padding()
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(recipe.title)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                    
                    HStack(alignment: .bottom, spacing: 8) {
                        Image(.caloriesIcon)
                            .resizable()
                            .renderingMode(.template)
                            .scaledToFit()
                            .foregroundStyle(.white)
                            .frame(width: 22)
                            .clipped()
                        
                        HStack(alignment: .center, spacing: 4) {
                            Text("\(recipe.calories)")
                                .font(.system(size: 18, weight: .bold))
                            Text("سعرة حرارية")
                                .font(.system(size: 16, weight: .regular))
                        }
                        .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 224)
        .background(.white)
        .cornerRadius(16)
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
    
    LargeRecipeCard(recipe: sampleRecipe)
        .environmentObject(FavoritesManager())
        .padding()
}
