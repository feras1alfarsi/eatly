//
//  MealTypeRow.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct MealTypeRow: View {
    var type: MealModel
    
    var body: some View {
        HStack(spacing: 8) {
            Text(type.rawValue)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.appDarkGray)
            
            Image(type.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 20)
                .clipped()
        }
    }
}

#Preview {
    MealTypeRow(type: .salad)
}

