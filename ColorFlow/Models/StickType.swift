//
//  StickType.swift
//  ColorFlow
//
//  Çubuk tiplerini ve özelliklerini tanımlar
//

import SwiftUI

enum StickType: String, Codable, CaseIterable {
    case normal
    case golden  // İleride: +50 coin
    case ice     // İleride: 2 hamlede erir
    case bomb    // İleride: Engele çarptığında patlar

    var color: Color {
        switch self {
        case .normal:
            return .blue
        case .golden:
            return .yellow
        case .ice:
            return .cyan
        case .bomb:
            return .red
        }
    }

    var glowColor: Color {
        switch self {
        case .normal:
            return .blue.opacity(0.6)
        case .golden:
            return .yellow.opacity(0.8)
        case .ice:
            return .cyan.opacity(0.5)
        case .bomb:
            return .red.opacity(0.7)
        }
    }

    var shouldIntroduceLater: Bool {
        // İlk 5-10 seviyede sadece normal çubuklar
        return self != .normal
    }
}
