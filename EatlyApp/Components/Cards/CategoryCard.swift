//
//  CategoryCard.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct CategoryCard: View {
    var category: CategoryModel
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(.primary100.opacity(0.05))
                    .frame(width: 64, height: 64)
                    .shadow(color: .primary100.opacity(0.1), radius: 2, y: 4)
                
                Image(category.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28)
                    .clipped()
            }
            
            Text(category.title)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.appDarkGray)
        }
    }
}

#Preview {
    CategoryCard(category: .weightMaintain)
}
