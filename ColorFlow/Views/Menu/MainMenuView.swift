//
//  MainMenuView.swift
//  ColorFlow
//
//  Ana menü ekranı
//

import SwiftUI

struct MainMenuView: View {
    @State private var showLevelSelect = false

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    colors: [
                        Color(red: 0.08, green: 0.08, blue: 0.18),
                        Color(red: 0.12, green: 0.12, blue: 0.28)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 40) {
                    Spacer()

                    // Logo & Title
                    VStack(spacing: 16) {
                        // Animated logo
                        ZStack {
                            Circle()
                                .fill(
                                    RadialGradient(
                                        colors: [
                                            Color.blue.opacity(0.6),
                                            Color.purple.opacity(0.3)
                                        ],
                                        center: .center,
                                        startRadius: 20,
                                        endRadius: 80
                                    )
                                )
                                .frame(width: 120, height: 120)
                                .blur(radius: 20)

                            Image(systemName: "arrow.triangle.branch")
                                .font(.system(size: 60, weight: .bold))
                                .foregroundColor(.white)
                        }

                        Text("COLOR FLOW")
                            .font(.system(size: 48, weight: .black))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple, .pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        Text("Çubukları Hizala, Yolu Temizle")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white.opacity(0.7))
                    }

                    Spacer()

                    // Menu Buttons
                    VStack(spacing: 16) {
                        NavigationLink(destination: LevelSelectView()) {
                            MenuButton(
                                title: "OYNA",
                                icon: "play.fill",
                                gradient: [.green, .blue]
                            )
                        }

                        Button(action: {
                            // TODO: Settings
                        }) {
                            MenuButton(
                                title: "AYARLAR",
                                icon: "gearshape.fill",
                                gradient: [.orange, .red]
                            )
                        }

                        Button(action: {
                            // TODO: How to play
                        }) {
                            MenuButton(
                                title: "NASIL OYNANIR",
                                icon: "questionmark.circle.fill",
                                gradient: [.purple, .pink]
                            )
                        }
                    }
                    .padding(.horizontal, 40)

                    Spacer()

                    // Footer
                    Text("v1.0.0")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.3))
                        .padding(.bottom, 20)
                }
            }
        }
    }
}

// MARK: - Menu Button Component

struct MenuButton: View {
    let title: String
    let icon: String
    let gradient: [Color]

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .semibold))

            Text(title)
                .font(.system(size: 20, weight: .bold))

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 16, weight: .semibold))
        }
        .foregroundColor(.white)
        .padding(.horizontal, 24)
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: gradient,
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .shadow(color: gradient.first?.opacity(0.5) ?? .clear, radius: 10, x: 0, y: 5)
        )
    }
}
