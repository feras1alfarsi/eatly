//
//  AppRouter.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/6.
//

import Foundation
import SwiftUI
import Combine

final class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
    
    func navigatTo(_ route: Routes) { path.append(route) }
    func pop() { if !path.isEmpty { path.removeLast() } }
    func popToRoot() { path.removeLast(path.count) }
}
