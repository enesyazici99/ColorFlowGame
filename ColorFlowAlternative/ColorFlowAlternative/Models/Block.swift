//
//  Block.swift
//  ColorFlowAlternative
//

import Foundation
import SwiftUI

struct Block: Identifiable, Equatable {
    let id: UUID
    var position: GridPosition
    let direction: Direction
    var isMoving: Bool
    var isExiting: Bool

    init(id: UUID = UUID(), position: GridPosition, direction: Direction) {
        self.id = id
        self.position = position
        self.direction = direction
        self.isMoving = false
        self.isExiting = false
    }

    var x: Int { position.x }
    var y: Int { position.y }
}
