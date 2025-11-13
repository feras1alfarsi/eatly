//
//  MealModel.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

enum MealModel: String, CaseIterable {
    case breakfast = "الفطور"
    case mainDish = "الوجبات الرئيسية"
    case salad = "السلطات"
    
    var iconName: ImageResource {
        switch self {
        case .breakfast: return .breakfastIcon
        case .mainDish: return .mainMealIcon
        case .salad: return .saladIcon
        }
    }
}
