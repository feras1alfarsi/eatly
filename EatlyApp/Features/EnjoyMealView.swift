//
//  EnjoyMealView.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

struct EnjoyMealView: View {
    @EnvironmentObject var router: AppRouter
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 48) {
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(Color.white)
                        .shadow(color: .primary100.opacity(0.3), radius: 16)
                    
                    VStack(spacing: 0) {
                        Text("بالعافية عليك ✨")
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundColor(.appDarkGray)
                        
                        Spacer()
                        
                        Image(.enjoyMealImg)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 280, height: 240)
                            .clipped()
                            .scaleEffect(isAnimating ? 1.06 : 0.96)
                            .animation(
                                .easeInOut(duration: 1.8)
                                .repeatForever(autoreverses: true),
                                value: isAnimating
                            )
                    }
                    .padding(EdgeInsets(top: 32, leading: 0, bottom: 0, trailing: 0))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 300)
                .padding(32)
                .opacity(isAnimating ? 1 : 0.95)
                .scaleEffect(isAnimating ? 1 : 0.98)
                .animation(.spring(response: 0.6, dampingFraction: 0.85), value: isAnimating)
                
                PrimaryButton(title: "العودة إلى التصفح") { router.popToRoot() }
                    .padding(.horizontal, 48)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    EnjoyMealView()
        .environmentObject(AppRouter())
}
