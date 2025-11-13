//
//  Recipe.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/3.
//

import SwiftUI

struct Recipe: Identifiable, Hashable {
    let id = UUID()
    let category: CategoryModel
    let mealType: MealModel
    let title: String
    let imageName: ImageResource
    let ingredients: [String]
    let steps: [String]
    
    // Nutrition info
    let time: Int
    let calories: Int
    let carbs: Double
    let protein: Double
    let fat: Double
}
