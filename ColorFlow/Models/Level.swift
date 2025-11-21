//
//  Level.swift
//  ColorFlow
//
//  Seviye verilerini temsil eden model
//

import Foundation

struct Level: Identifiable, Codable {
    let id: Int
    let name: String
    let gridRows: Int
    let gridCols: Int
    let sticks: [Stick]
    let optimalMoves: Int?
    let difficulty: Difficulty

    enum Difficulty: String, Codable {
        case easy
        case medium
        case hard
        case expert

        var displayName: String {
            switch self {
            case .easy: return "Kolay"
            case .medium: return "Orta"
            case .hard: return "Zor"
            case .expert: return "Uzman"
            }
        }
    }

    init(
        id: Int,
        name: String,
        gridRows: Int,
        gridCols: Int,
        sticks: [Stick],
        optimalMoves: Int? = nil,
        difficulty: Difficulty = .easy
    ) {
        self.id = id
        self.name = name
        self.gridRows = gridRows
        self.gridCols = gridCols
        self.sticks = sticks
        self.optimalMoves = optimalMoves
        self.difficulty = difficulty
    }
}

// Level Progress Tracking
struct LevelProgress: Codable {
    var levelId: Int
    var isCompleted: Bool
    var bestMoves: Int?
    var stars: Int // 1-3 stars based on moves

    init(levelId: Int) {
        self.levelId = levelId
        self.isCompleted = false
        self.bestMoves = nil
        self.stars = 0
    }
}
