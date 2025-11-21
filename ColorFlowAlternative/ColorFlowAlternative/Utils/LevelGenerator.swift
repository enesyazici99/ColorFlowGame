//
//  LevelGenerator.swift
//  ColorFlowAlternative
//

import Foundation

struct LevelConfig {
    let size: Int
    let variance: Int
}

class LevelGenerator {
    static let configs: [LevelConfig] = [
        LevelConfig(size: 5, variance: 1),   // 5x5 ±1
        LevelConfig(size: 7, variance: 1),   // 7x7 ±1
        LevelConfig(size: 10, variance: 2),  // 10x10 ±2
        LevelConfig(size: 15, variance: 3),  // 15x15 ±3
        LevelConfig(size: 20, variance: 4),  // 20x20 ±4
    ]

    /// Generate a solvable level for the given level number
    static func generateLevel(number: Int) -> (blocks: [Block], gridWidth: Int, gridHeight: Int) {
        let configIndex = min(number - 1, configs.count - 1)
        let config = configs[configIndex]

        // Randomize grid size
        let variance = config.variance
        let gridWidth = config.size + Int.random(in: -variance...variance)
        let gridHeight = config.size + Int.random(in: -variance...variance)

        var blocks: [Block] = []
        var occupiedCells = Set<GridPosition>()

        // Get all edge positions
        var edgePositions: [GridPosition] = []

        // Top and bottom edges
        for x in 0..<gridWidth {
            edgePositions.append(GridPosition(x: x, y: 0))
            edgePositions.append(GridPosition(x: x, y: gridHeight - 1))
        }

        // Left and right edges (excluding corners)
        for y in 1..<(gridHeight - 1) {
            edgePositions.append(GridPosition(x: 0, y: y))
            edgePositions.append(GridPosition(x: gridWidth - 1, y: y))
        }

        // Shuffle edge positions
        edgePositions.shuffle()

        // For each edge position, try to create a path inward
        for edgePos in edgePositions {
            // Skip if occupied
            if occupiedCells.contains(edgePos) { continue }

            // Get direction from edge to inside
            guard let directionInward = getDirectionFromEdge(
                position: edgePos,
                gridWidth: gridWidth,
                gridHeight: gridHeight
            ) else { continue }

            // Try to find an empty cell by moving inward
            var currentPos = edgePos
            var foundEmpty = false
            var targetPos = currentPos

            // Move inward
            for _ in 0..<max(gridWidth, gridHeight) {
                let nextPos = directionInward.nextPosition(from: currentPos)

                if !isValidAndEmpty(nextPos, gridWidth: gridWidth, gridHeight: gridHeight, occupied: occupiedCells) {
                    // Can't move further
                    if isValidAndEmpty(currentPos, gridWidth: gridWidth, gridHeight: gridHeight, occupied: occupiedCells) {
                        targetPos = currentPos
                        foundEmpty = true
                    }
                    break
                }

                currentPos = nextPos

                // Randomly decide to stop
                if Double.random(in: 0...1) < 0.3 {
                    targetPos = currentPos
                    foundEmpty = true
                    break
                }
            }

            // Place block if found empty position
            if foundEmpty && isValidAndEmpty(targetPos, gridWidth: gridWidth, gridHeight: gridHeight, occupied: occupiedCells) {
                let block = Block(
                    position: targetPos,
                    direction: directionInward.opposite
                )
                blocks.append(block)
                occupiedCells.insert(targetPos)
            }
        }

        return (blocks, gridWidth, gridHeight)
    }

    /// Generate level from custom shape (for level designer)
    static func generateFromShape(selectedCells: [GridPosition]) -> (blocks: [Block], gridWidth: Int, gridHeight: Int) {
        guard !selectedCells.isEmpty else {
            return ([], 10, 10)
        }

        // Find grid bounds
        let maxX = selectedCells.map { $0.x }.max() ?? 0
        let maxY = selectedCells.map { $0.y }.max() ?? 0
        let gridWidth = maxX + 1
        let gridHeight = maxY + 1

        // Create blocks with random directions
        let blocks = selectedCells.map { position in
            Block(
                position: position,
                direction: Direction.allCases.randomElement()!
            )
        }

        return (blocks, gridWidth, gridHeight)
    }

    // MARK: - Helper Methods

    private static func getDirectionFromEdge(
        position: GridPosition,
        gridWidth: Int,
        gridHeight: Int
    ) -> Direction? {
        let onTop = position.y == 0
        let onBottom = position.y == gridHeight - 1
        let onLeft = position.x == 0
        let onRight = position.x == gridWidth - 1

        if onTop { return .down }
        if onBottom { return .up }
        if onLeft { return .right }
        if onRight { return .left }

        // Not on edge, return random
        return Direction.allCases.randomElement()
    }

    private static func isValidAndEmpty(
        _ position: GridPosition,
        gridWidth: Int,
        gridHeight: Int,
        occupied: Set<GridPosition>
    ) -> Bool {
        guard position.x >= 0 && position.x < gridWidth &&
              position.y >= 0 && position.y < gridHeight else {
            return false
        }
        return !occupied.contains(position)
    }
}
