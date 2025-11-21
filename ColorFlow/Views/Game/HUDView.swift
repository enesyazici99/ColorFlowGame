//
//  HUDView.swift
//  ColorFlow
//
//  Oyun üst barı - Hamle sayısı, butonlar
//

import SwiftUI

struct HUDView: View {
    @ObservedObject var engine: GameEngine
    let onReset: () -> Void
    let onMenu: () -> Void

    var body: some View {
        HStack(spacing: 20) {
            // Menu Button
            Button(action: onMenu) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        Circle()
                            .fill(Color.white.opacity(0.15))
                    )
            }

            Spacer()

            // Move Counter
            VStack(spacing: 4) {
                Text("HAMLE")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white.opacity(0.7))

                Text("\(engine.moveCount)")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .contentTransition(.numericText())
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(Color.white.opacity(0.15))
            )

            Spacer()

            // Reset & Undo Buttons
            HStack(spacing: 12) {
                // Undo Button
                Button(action: {
                    engine.undoLastMove()
                }) {
                    Image(systemName: "arrow.uturn.backward")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(engine.moveCount > 0 ? .white : .white.opacity(0.3))
                        .frame(width: 44, height: 44)
                        .background(
                            Circle()
                                .fill(Color.white.opacity(engine.moveCount > 0 ? 0.15 : 0.05))
                        )
                }
                .disabled(engine.moveCount == 0)

                // Reset Button
                Button(action: onReset) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(
                            Circle()
                                .fill(Color.white.opacity(0.15))
                        )
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}
