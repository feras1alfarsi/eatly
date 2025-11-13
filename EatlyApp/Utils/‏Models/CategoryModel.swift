//
//  CategoryModel.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import SwiftUI

enum CategoryModel: CaseIterable, Identifiable {
    case generalHealth
    case weightLoss
    case weightGain
    case weightMaintain
    
    var title: String {
        switch self {
        case .generalHealth: return "صحي عام"
        case .weightLoss: return "خسارة وزن"
        case .weightGain: return "زيادة وزن"
        case .weightMaintain: return "ثبات وزن"
        }
    }
    
    var id: String { title }
    
    var navigationTitle: String {
        switch self {
        case .generalHealth: return "وصفات الطعام الصحي"
        case .weightLoss: return "وصفات خسارة الوزن"
        case .weightGain: return "وصفات زيادة الوزن"
        case .weightMaintain: return "وصفات تثبيت الوزن"
        }
    }
    
    var iconName: ImageResource {
        switch self {
        case .generalHealth: return .healthIcon
        case .weightLoss: return .saladIcon
        case .weightGain: return .weightGainIcon
        case .weightMaintain: return .weightMaintainIcon
        }
    }
}
