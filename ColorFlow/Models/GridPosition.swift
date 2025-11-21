//
//  GridPosition.swift
//  ColorFlow
//
//  Grid koordinatlarını temsil eden model
//

import Foundation

struct GridPosition: Equatable, Hashable, Codable {
    var row: Int
    var col: Int

    init(_ row: Int, _ col: Int) {
        self.row = row
        self.col = col
    }

    // Yön bazlı hareket
    func moved(in direction: Direction, by steps: Int = 1) -> GridPosition {
        switch direction {
        case .up:
            return GridPosition(row - steps, col)
        case .down:
            return GridPosition(row + steps, col)
        case .left:
            return GridPosition(row, col - steps)
        case .right:
            return GridPosition(row, col + steps)
        }
    }

    // Pozisyonun grid içinde olup olmadığını kontrol et
    func isValid(gridRows: Int, gridCols: Int) -> Bool {
        return row >= 0 && row < gridRows && col >= 0 && col < gridCols
    }
}

enum Direction: String, Codable, CaseIterable {
    case up
    case down
    case left
    case right

    var arrow: String {
        switch self {
        case .up: return "arrow.up"
        case .down: return "arrow.down"
        case .left: return "arrow.left"
        case .right: return "arrow.right"
        }
    }

    var opposite: Direction {
        switch self {
        case .up: return .down
        case .down: return .up
        case .left: return .right
        case .right: return .left
        }
    }
}
