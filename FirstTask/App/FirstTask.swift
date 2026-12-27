//
//  FirstTask.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//
import SwiftUI

@main
struct FirstTask: App {
    private let container = AppContainer()
    @StateObject private var lang = LanguageManager()

    var body: some Scene {
        WindowGroup {
            ProductListView(
                viewModel: container.makeListViewModel(),
                makeDetailViewModel: container.makeDetailViewModel
            )
            .environmentObject(lang)
            .environment(\.locale, lang.locale)
            .environment(\.layoutDirection, lang.layoutDirection)
        }
    }
}
