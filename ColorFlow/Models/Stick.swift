//
//  Stick.swift
//  ColorFlow
//
//  Oyundaki çubukları temsil eden model
//

import Foundation

struct Stick: Identifiable, Equatable, Codable {
    let id: UUID
    var position: GridPosition  // Çubuğun başlangıç pozisyonu
    let length: Int             // Çubuğun uzunluğu (kaç hücre)
    let direction: Direction    // Hareket yönü
    let orientation: Orientation // Yatay mı dikey mi
    var type: StickType
    var color: String           // Hex color code

    // Özel çubuk durumları
    var iceRemainingMoves: Int? // Ice stick için kalan hamle sayısı
    var hasExited: Bool = false // Grid'den çıkıp çıkmadığı

    init(
        id: UUID = UUID(),
        position: GridPosition,
        length: Int,
        direction: Direction,
        orientation: Orientation,
        type: StickType = .normal,
        color: String? = nil
    ) {
        self.id = id
        self.position = position
        self.length = length
        self.direction = direction
        self.orientation = orientation
        self.type = type
        self.color = color ?? Self.randomColor()

        if type == .ice {
            self.iceRemainingMoves = 2
        }
    }

    // Çubuğun kapladığı tüm hücreleri döndür
    func occupiedPositions() -> [GridPosition] {
        var positions: [GridPosition] = []
        for i in 0..<length {
            let pos: GridPosition
            switch orientation {
            case .horizontal:
                pos = GridPosition(position.row, position.col + i)
            case .vertical:
                pos = GridPosition(position.row + i, position.col)
            }
            positions.append(pos)
        }
        return positions
    }

    // Çubuğun ok ucunun konumu (hareket yönüne göre)
    func arrowPosition() -> GridPosition {
        let positions = occupiedPositions()
        switch direction {
        case .up:
            return positions.first ?? position
        case .down:
            return positions.last ?? position
        case .left:
            return positions.first ?? position
        case .right:
            return positions.last ?? position
        }
    }

    // Random renk generator
    private static func randomColor() -> String {
        let colors = [
            "#FF6B6B", "#4ECDC4", "#45B7D1", "#FFA07A",
            "#98D8C8", "#F7DC6F", "#BB8FCE", "#85C1E2",
            "#F8B4B4", "#52D681", "#FF9CEE", "#FFD93D"
        ]
        return colors.randomElement() ?? "#4ECDC4"
    }
}

enum Orientation: String, Codable {
    case horizontal
    case vertical
}
