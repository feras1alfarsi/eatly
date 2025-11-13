//
//  String.swift
//  EatlyApp
//
//  Created by ALI HAMED on 2025/11/5.
//

import Foundation

extension String {
    var trimmedAndFolded: String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
    }
}
