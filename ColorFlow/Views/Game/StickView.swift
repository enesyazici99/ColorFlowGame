//
//  StickView.swift
//  ColorFlow
//
//  İnce çizgili çubuk görselleştirmesi - Ok işareti dahil
//

import SwiftUI

struct StickView: View {
    let stick: Stick
    let cellSize: CGFloat
    let isShaking: Bool
    let isExiting: Bool

    @State private var shakeOffset: CGFloat = 0

    var body: some View {
        ZStack {
            // Ana çubuk çizgisi (ince)
            stickShape
                .stroke(
                    LinearGradient(
                        colors: [
                            hexToColor(stick.color),
                            hexToColor(stick.color).opacity(0.8)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: lineWidth
                )
                .shadow(
                    color: hexToColor(stick.color).opacity(0.6),
                    radius: 8,
                    x: 0,
                    y: 0
                )

            // Ok işareti
            arrowIndicator
        }
        .opacity(isExiting ? 0 : 1)
        .scaleEffect(isExiting ? 1.5 : 1)
        .offset(x: isShaking ? shakeOffset : 0)
        .onChange(of: isShaking) { newValue in
            if newValue {
                performShake()
            }
        }
    }

    // MARK: - Stick Shape (İnce çizgi)

    private var stickShape: some Shape {
        StickLine(
            orientation: stick.orientation,
            length: stick.length,
            cellSize: cellSize
        )
    }

    private var lineWidth: CGFloat {
        // Çubuk kalınlığı - ince olmalı
        cellSize * 0.15 // Hücre boyutunun %15'i
    }

    // MARK: - Arrow Indicator

    private var arrowIndicator: some View {
        Image(systemName: stick.direction.arrow)
            .font(.system(size: cellSize * 0.35, weight: .bold))
            .foregroundColor(.white)
            .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 1)
            .position(arrowPosition)
    }

    private var arrowPosition: CGPoint {
        let padding = cellSize * 0.5
        let stickLength = CGFloat(stick.length) * cellSize

        switch stick.orientation {
        case .horizontal:
            let x: CGFloat
            switch stick.direction {
            case .left:
                x = padding
            case .right:
                x = stickLength - padding
            default:
                x = stickLength / 2
            }
            return CGPoint(x: x, y: cellSize / 2)

        case .vertical:
            let y: CGFloat
            switch stick.direction {
            case .up:
                y = padding
            case .down:
                y = stickLength - padding
            default:
                y = stickLength / 2
            }
            return CGPoint(x: cellSize / 2, y: y)
        }
    }

    // MARK: - Shake Animation

    private func performShake() {
        let animation = Animation
            .spring(response: 0.15, dampingFraction: 0.3)
            .repeatCount(3, autoreverses: true)

        withAnimation(animation) {
            shakeOffset = 8
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                shakeOffset = 0
            }
        }
    }

    // MARK: - Helper

    private func hexToColor(_ hex: String) -> Color {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }

        return Color(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}

// MARK: - Custom Shape: Thin Line

struct StickLine: Shape {
    let orientation: Orientation
    let length: Int
    let cellSize: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()

        let padding = cellSize * 0.2
        let endPoint: CGPoint

        switch orientation {
        case .horizontal:
            let startX = padding
            let endX = CGFloat(length) * cellSize - padding
            let centerY = cellSize / 2

            path.move(to: CGPoint(x: startX, y: centerY))
            path.addLine(to: CGPoint(x: endX, y: centerY))

            // Uç kısımları yuvarlat (cap)
            path.addArc(
                center: CGPoint(x: startX, y: centerY),
                radius: 2,
                startAngle: .zero,
                endAngle: .degrees(360),
                clockwise: true
            )
            path.addArc(
                center: CGPoint(x: endX, y: centerY),
                radius: 2,
                startAngle: .zero,
                endAngle: .degrees(360),
                clockwise: true
            )

        case .vertical:
            let centerX = cellSize / 2
            let startY = padding
            let endY = CGFloat(length) * cellSize - padding

            path.move(to: CGPoint(x: centerX, y: startY))
            path.addLine(to: CGPoint(x: centerX, y: endY))

            // Uç kısımları yuvarlat (cap)
            path.addArc(
                center: CGPoint(x: centerX, y: startY),
                radius: 2,
                startAngle: .zero,
                endAngle: .degrees(360),
                clockwise: true
            )
            path.addArc(
                center: CGPoint(x: centerX, y: endY),
                radius: 2,
                startAngle: .zero,
                endAngle: .degrees(360),
                clockwise: true
            )
        }

        return path
    }
}
