//
//  PrimaryButton.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/3.
//

import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    var activeColor: Color = .primary100
    var isPressedColor: Color = .primary100.opacity(0.9)
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .font(.system(size: 18, weight: .medium))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .background(getBackgroundColor(for: configuration))
            .cornerRadius(16)
    }
    
    private func getBackgroundColor(for configuration: Configuration) -> Color {
        return configuration.isPressed ? isPressedColor : activeColor
    }
}

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    
    init(title: String,
         action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    var body: some View {
        Button(title, action: action)
            .buttonStyle(PrimaryButtonStyle())
    }
}

#Preview {
    PrimaryButton(title: "title") {
        print("PrimaryButton tapped!")
    }
    .padding(60)
}
