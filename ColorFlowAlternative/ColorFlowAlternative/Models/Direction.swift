//
//  Direction.swift
//  ColorFlowAlternative
//

import Foundation

enum Direction: String, CaseIterable {
    case up
    case down
    case left
    case right

    /// Get the opposite direction
    var opposite: Direction {
        switch self {
        case .up: return .down
        case .down: return .up
        case .left: return .right
        case .right: return .left
        }
    }

    /// Get the next coordinates based on this direction
    func nextPosition(from position: GridPosition) -> GridPosition {
        switch self {
        case .up:
            return GridPosition(x: position.x, y: position.y - 1)
        case .down:
            return GridPosition(x: position.x, y: position.y + 1)
        case .left:
            return GridPosition(x: position.x - 1, y: position.y)
        case .right:
            return GridPosition(x: position.x + 1, y: position.y)
        }
    }

    /// Get rotation angle for arrow icon
    var rotationAngle: Double {
        switch self {
        case .up: return 0
        case .right: return 90
        case .down: return 180
        case .left: return 270
        }
    }
}

struct GridPosition: Equatable, Hashable {
    let x: Int
    let y: Int
}
