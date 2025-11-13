//
//  EatlyApp.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/2.
//

import SwiftUI

// MARK: - App Entry
@main
struct EatlyApp: App {
    @StateObject var favoritesManager = FavoritesManager()
    @StateObject var router = AppRouter()

    init() {
        let appearance = UINavigationBarAppearance()
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.appDarkGray]
        appearance.titleTextAttributes = [.foregroundColor: UIColor.appDarkGray]
        UINavigationBar.appearance().tintColor = UIColor.appDarkGray
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(favoritesManager)
                .environmentObject(router)
        }
    }
}
