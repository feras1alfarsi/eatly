//
//  NutritionCircle.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct NutritionCircle: View {
    var label: String
    var value: Int
    var unit: String = "جم"
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(.white)
                    .frame(width: 64, height: 64)
                    .overlay(Circle().stroke(.primary100, lineWidth: 2))
                
                VStack(spacing: 2) {
                    Text("\(value)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.appDarkGray)
                    
                    Text(unit)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.appDarkGray)
                }
            }
            
            Text(label)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    NutritionCircle(label: "كربوهيدرات", value: Int(77))
}
