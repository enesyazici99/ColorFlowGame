//
//  LevelSelectView.swift
//  ColorFlow
//
//  Seviye seçim ekranı
//

import SwiftUI

struct LevelSelectView: View {
    @StateObject private var levelManager = LevelManager.shared
    @Environment(\.dismiss) private var dismiss

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.1, green: 0.1, blue: 0.2),
                    Color(red: 0.15, green: 0.15, blue: 0.3)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(
                                Circle()
                                    .fill(Color.white.opacity(0.15))
                            )
                    }

                    Spacer()

                    Text("Seviye Seç")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Spacer()

                    // Placeholder for symmetry
                    Color.clear
                        .frame(width: 44, height: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)

                // Level Grid
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(levelManager.levels) { level in
                            NavigationLink(destination: GameView(level: level)) {
                                LevelCard(level: level)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Level Card

struct LevelCard: View {
    let level: Level

    var body: some View {
        VStack(spacing: 12) {
            // Level number
            Text("\(level.id)")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)

            // Difficulty indicator
            Text(level.difficulty.displayName)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(difficultyColor)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(
                    Capsule()
                        .fill(difficultyColor.opacity(0.2))
                )

            // Stars (placeholder)
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { _ in
                    Image(systemName: "star")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.1),
                            Color.white.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }

    private var difficultyColor: Color {
        switch level.difficulty {
        case .easy:
            return .green
        case .medium:
            return .yellow
        case .hard:
            return .orange
        case .expert:
            return .red
        }
    }
}
