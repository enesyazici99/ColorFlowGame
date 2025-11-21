//
//  ColorFlowApp.swift
//  ColorFlow
//
//  Ana uygulama entry point
//

import SwiftUI

@main
struct ColorFlowApp: App {
    init() {
        // App initialization
        setupApp()
    }

    var body: some Scene {
        WindowGroup {
            MainMenuView()
        }
    }

    private func setupApp() {
        // Load levels
        LevelManager.shared.loadLevels()

        print("🎮 Color Flow initialized")
        print("📦 Loaded \(LevelManager.shared.levels.count) levels")
    }
}
