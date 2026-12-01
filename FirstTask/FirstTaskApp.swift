//
//  FirstTaskApp.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

import SwiftUI

@main
struct FirstTaskApp: App {
    @StateObject var lang = LanguageManager()

    var body: some Scene {
        WindowGroup {
            ProductList(productService: ProductService())
                .environmentObject(lang)
                .environment(\.locale, lang.locale)
                .environment(\.layoutDirection, lang.layoutDirection)
        }
    }
}
