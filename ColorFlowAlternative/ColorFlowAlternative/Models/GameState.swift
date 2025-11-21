//
//  GameState.swift
//  ColorFlowAlternative
//

import Foundation
import SwiftUI

class GameState: ObservableObject {
    @Published var blocks: [Block]
    @Published var gridWidth: Int
    @Published var gridHeight: Int
    @Published var mistakes: Int
    @Published var level: Int
    @Published var isGameOver: Bool
    @Published var isLevelComplete: Bool

    let maxMistakes = 3

    init(blocks: [Block], gridWidth: Int, gridHeight: Int, level: Int) {
        self.blocks = blocks
        self.gridWidth = gridWidth
        self.gridHeight = gridHeight
        self.level = level
        self.mistakes = 0
        self.isGameOver = false
        self.isLevelComplete = false
    }

    /// Check if position is out of bounds
    func isOutOfBounds(_ position: GridPosition) -> Bool {
        return position.x < 0 || position.x >= gridWidth ||
               position.y < 0 || position.y >= gridHeight
    }

    /// Get block at specific position
    func blockAt(_ position: GridPosition) -> Block? {
        return blocks.first { $0.position == position && !$0.isExiting }
    }

    /// Find block by ID
    func block(withId id: UUID) -> Block? {
        return blocks.first { $0.id == id }
    }

    /// Update a specific block
    func updateBlock(_ block: Block) {
        if let index = blocks.firstIndex(where: { $0.id == block.id }) {
            blocks[index] = block
        }
    }

    /// Remove a block
    func removeBlock(withId id: UUID) {
        blocks.removeAll { $0.id == id }
    }

    /// Add a mistake
    func addMistake() {
        mistakes += 1
        if mistakes >= maxMistakes {
            isGameOver = true
        }
    }

    /// Check if level is complete
    func checkLevelComplete() {
        if blocks.isEmpty {
            isLevelComplete = true
        }
    }

    /// Reset mistakes
    func resetMistakes() {
        mistakes = 0
        isGameOver = false
        isLevelComplete = false
    }
}
