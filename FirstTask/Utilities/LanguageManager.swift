//
//  LanguageManager.swift
//  FirstTask
//
//  Created by Fatma on 01/12/2026.
//

import SwiftUI
internal import Combine

final class LanguageManager: ObservableObject {
    @Published var code: String {
        didSet { UserDefaults.standard.set(code, forKey: "appLanguage") }
    }

    init() {
        code = UserDefaults.standard.string(forKey: "appLanguage") ?? "en"  // default English
    }

    var locale: Locale { Locale(identifier: code) }
    var layoutDirection: LayoutDirection { code == "ar" ? .rightToLeft : .leftToRight }

    func toggle() { code = (code == "en") ? "ar" : "en" }
}
