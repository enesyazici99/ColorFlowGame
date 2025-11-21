//
//  GameView.swift
//  ColorFlow
//
//  Ana oyun ekranı - Dinamik grid ve çubuklar
//

import SwiftUI

struct GameView: View {
    @StateObject private var engine: GameEngine
    @Environment(\.dismiss) private var dismiss

    let level: Level

    init(level: Level) {
        self.level = level
        _engine = StateObject(wrappedValue: GameEngine(level: level))
    }

    var body: some View {
        ZStack {
            // Background gradient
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
                // HUD
                HUDView(
                    engine: engine,
                    onReset: {
                        engine.resetLevel()
                    },
                    onMenu: {
                        dismiss()
                    }
                )

                Spacer()

                // Game Grid
                GeometryReader { geometry in
                    let gridWidth = min(geometry.size.width, geometry.size.height * 0.8)
                    let cellSize = gridWidth / CGFloat(max(level.gridCols, level.gridRows))

                    ZStack {
                        // Grid background
                        GridBackground(
                            rows: level.gridRows,
                            cols: level.gridCols,
                            cellSize: cellSize
                        )

                        // Sticks
                        ForEach(engine.sticks) { stick in
                            StickView(
                                stick: stick,
                                cellSize: cellSize,
                                isShaking: engine.shakingStickId == stick.id,
                                isExiting: engine.exitingStickIds.contains(stick.id)
                            )
                            .position(
                                x: CGFloat(stick.position.col) * cellSize + (CGFloat(stick.orientation == .horizontal ? stick.length : 1) * cellSize / 2),
                                y: CGFloat(stick.position.row) * cellSize + (CGFloat(stick.orientation == .vertical ? stick.length : 1) * cellSize / 2)
                            )
                            .onTapGesture {
                                engine.attemptMove(stickId: stick.id)
                            }
                        }
                    }
                    .frame(width: gridWidth, height: gridWidth)
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                }

                Spacer()
            }

            // Level Complete Overlay
            if engine.isLevelComplete {
                LevelCompleteView(
                    moveCount: engine.moveCount,
                    optimalMoves: level.optimalMoves,
                    onNext: {
                        // TODO: Load next level
                        dismiss()
                    },
                    onReplay: {
                        engine.resetLevel()
                    },
                    onMenu: {
                        dismiss()
                    }
                )
                .transition(.scale.combined(with: .opacity))
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Grid Background

struct GridBackground: View {
    let rows: Int
    let cols: Int
    let cellSize: CGFloat

    var body: some View {
        Canvas { context, size in
            let gridWidth = CGFloat(cols) * cellSize
            let gridHeight = CGFloat(rows) * cellSize

            // Draw cells
            for row in 0..<rows {
                for col in 0..<cols {
                    let rect = CGRect(
                        x: CGFloat(col) * cellSize,
                        y: CGFloat(row) * cellSize,
                        width: cellSize,
                        height: cellSize
                    )

                    // Cell background
                    context.fill(
                        Path(roundedRect: rect.insetBy(dx: 1, dy: 1), cornerRadius: 4),
                        with: .color(.white.opacity(0.03))
                    )

                    // Cell border
                    context.stroke(
                        Path(roundedRect: rect.insetBy(dx: 1, dy: 1), cornerRadius: 4),
                        with: .color(.white.opacity(0.08)),
                        lineWidth: 1
                    )
                }
            }
        }
        .frame(width: CGFloat(cols) * cellSize, height: CGFloat(rows) * cellSize)
    }
}

// MARK: - Level Complete View

struct LevelCompleteView: View {
    let moveCount: Int
    let optimalMoves: Int?
    let onNext: () -> Void
    let onReplay: () -> Void
    let onMenu: () -> Void

    var stars: Int {
        guard let optimal = optimalMoves else { return 3 }
        if moveCount <= optimal {
            return 3
        } else if moveCount <= optimal + 3 {
            return 2
        } else {
            return 1
        }
    }

    var body: some View {
        ZStack {
            // Backdrop
            Color.black.opacity(0.7)
                .ignoresSafeArea()

            // Content card
            VStack(spacing: 24) {
                // Title
                Text("TEBRİKLER!")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                // Stars
                HStack(spacing: 16) {
                    ForEach(0..<3, id: \.self) { index in
                        Image(systemName: index < stars ? "star.fill" : "star")
                            .font(.system(size: 36))
                            .foregroundColor(index < stars ? .yellow : .gray)
                    }
                }
                .padding(.vertical, 8)

                // Stats
                VStack(spacing: 12) {
                    HStack {
                        Text("Hamle Sayısı:")
                            .foregroundColor(.white.opacity(0.7))
                        Spacer()
                        Text("\(moveCount)")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }

                    if let optimal = optimalMoves {
                        HStack {
                            Text("Optimal Hamle:")
                                .foregroundColor(.white.opacity(0.7))
                            Spacer()
                            Text("\(optimal)")
                                .fontWeight(.bold)
                                .foregroundColor(.green)
                        }
                    }
                }
                .padding(.horizontal, 24)

                Divider()
                    .background(Color.white.opacity(0.2))

                // Buttons
                VStack(spacing: 12) {
                    Button(action: onNext) {
                        HStack {
                            Text("Sonraki Seviye")
                                .fontWeight(.semibold)
                            Image(systemName: "arrow.right")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }

                    HStack(spacing: 12) {
                        Button(action: onReplay) {
                            HStack {
                                Image(systemName: "arrow.clockwise")
                                Text("Tekrar")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.15))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }

                        Button(action: onMenu) {
                            HStack {
                                Image(systemName: "house")
                                Text("Menü")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.15))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                    }
                }
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.2, green: 0.2, blue: 0.35),
                                Color(red: 0.15, green: 0.15, blue: 0.3)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .black.opacity(0.5), radius: 20, x: 0, y: 10)
            )
            .padding(40)
        }
    }
}
