//
//  LevelManager.swift
//  ColorFlow
//
//  Seviye yönetimi - JSON'dan seviye yükleme
//

import Foundation

class LevelManager: ObservableObject {
    static let shared = LevelManager()

    @Published var levels: [Level] = []
    @Published var currentLevelIndex: Int = 0

    private init() {
        loadLevels()
    }

    func loadLevels() {
        // Hardcoded levels for initial version
        levels = createSampleLevels()
    }

    func loadLevelsFromJSON() {
        guard let url = Bundle.main.url(forResource: "Levels", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let loadedLevels = try? JSONDecoder().decode([Level].self, from: data) else {
            print("⚠️ Levels.json not found, using hardcoded levels")
            levels = createSampleLevels()
            return
        }

        levels = loadedLevels
    }

    func getLevel(id: Int) -> Level? {
        return levels.first { $0.id == id }
    }

    func nextLevel() -> Level? {
        currentLevelIndex += 1
        return currentLevelIndex < levels.count ? levels[currentLevelIndex] : nil
    }

    // MARK: - Sample Levels (Hardcoded)

    private func createSampleLevels() -> [Level] {
        var levels: [Level] = []

        // Level 1: Tutorial - Single horizontal stick
        levels.append(
            Level(
                id: 1,
                name: "Başlangıç",
                gridRows: 5,
                gridCols: 5,
                sticks: [
                    Stick(
                        position: GridPosition(2, 1),
                        length: 3,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#4ECDC4"
                    )
                ],
                optimalMoves: 1,
                difficulty: .easy
            )
        )

        // Level 2: Two horizontal sticks
        levels.append(
            Level(
                id: 2,
                name: "İki Çubuk",
                gridRows: 5,
                gridCols: 5,
                sticks: [
                    Stick(
                        position: GridPosition(1, 0),
                        length: 3,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#FF6B6B"
                    ),
                    Stick(
                        position: GridPosition(3, 1),
                        length: 3,
                        direction: .left,
                        orientation: .horizontal,
                        color: "#4ECDC4"
                    )
                ],
                optimalMoves: 2,
                difficulty: .easy
            )
        )

        // Level 3: Vertical stick intro
        levels.append(
            Level(
                id: 3,
                name: "Dikey Hareket",
                gridRows: 6,
                gridCols: 5,
                sticks: [
                    Stick(
                        position: GridPosition(1, 2),
                        length: 3,
                        direction: .down,
                        orientation: .vertical,
                        color: "#45B7D1"
                    ),
                    Stick(
                        position: GridPosition(2, 0),
                        length: 2,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#FFA07A"
                    )
                ],
                optimalMoves: 2,
                difficulty: .easy
            )
        )

        // Level 4: Simple collision puzzle
        levels.append(
            Level(
                id: 4,
                name: "Engel",
                gridRows: 6,
                gridCols: 6,
                sticks: [
                    Stick(
                        position: GridPosition(2, 1),
                        length: 3,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#FF6B6B"
                    ),
                    Stick(
                        position: GridPosition(1, 3),
                        length: 4,
                        direction: .down,
                        orientation: .vertical,
                        color: "#4ECDC4"
                    ),
                    Stick(
                        position: GridPosition(3, 4),
                        length: 2,
                        direction: .up,
                        orientation: .vertical,
                        color: "#F7DC6F"
                    )
                ],
                optimalMoves: 3,
                difficulty: .medium
            )
        )

        // Level 5: Complex grid
        levels.append(
            Level(
                id: 5,
                name: "Labirent",
                gridRows: 7,
                gridCols: 7,
                sticks: [
                    Stick(
                        position: GridPosition(1, 1),
                        length: 2,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#FF6B6B"
                    ),
                    Stick(
                        position: GridPosition(1, 4),
                        length: 3,
                        direction: .down,
                        orientation: .vertical,
                        color: "#4ECDC4"
                    ),
                    Stick(
                        position: GridPosition(3, 2),
                        length: 3,
                        direction: .left,
                        orientation: .horizontal,
                        color: "#45B7D1"
                    ),
                    Stick(
                        position: GridPosition(2, 5),
                        length: 2,
                        direction: .up,
                        orientation: .vertical,
                        color: "#FFA07A"
                    ),
                    Stick(
                        position: GridPosition(5, 1),
                        length: 4,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#98D8C8"
                    )
                ],
                optimalMoves: 5,
                difficulty: .medium
            )
        )

        // Level 6: More complex
        levels.append(
            Level(
                id: 6,
                name: "Karmaşık",
                gridRows: 8,
                gridCols: 8,
                sticks: [
                    Stick(
                        position: GridPosition(2, 1),
                        length: 3,
                        direction: .down,
                        orientation: .vertical,
                        color: "#FF6B6B"
                    ),
                    Stick(
                        position: GridPosition(1, 3),
                        length: 4,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#4ECDC4"
                    ),
                    Stick(
                        position: GridPosition(4, 2),
                        length: 3,
                        direction: .up,
                        orientation: .vertical,
                        color: "#45B7D1"
                    ),
                    Stick(
                        position: GridPosition(3, 5),
                        length: 2,
                        direction: .left,
                        orientation: .horizontal,
                        color: "#FFA07A"
                    ),
                    Stick(
                        position: GridPosition(5, 4),
                        length: 3,
                        direction: .right,
                        orientation: .horizontal,
                        color: "#F7DC6F"
                    ),
                    Stick(
                        position: GridPosition(2, 6),
                        length: 4,
                        direction: .down,
                        orientation: .vertical,
                        color: "#BB8FCE"
                    )
                ],
                optimalMoves: 7,
                difficulty: .hard
            )
        )

        // Level 7-10: Add more variety
        for i in 7...10 {
            levels.append(
                Level(
                    id: i,
                    name: "Seviye \(i)",
                    gridRows: 8 + (i - 7),
                    gridCols: 8 + (i - 7),
                    sticks: generateRandomSticks(count: 4 + i, gridSize: 8 + (i - 7)),
                    optimalMoves: nil,
                    difficulty: i < 9 ? .hard : .expert
                )
            )
        }

        return levels
    }

    private func generateRandomSticks(count: Int, gridSize: Int) -> [Stick] {
        var sticks: [Stick] = []

        for _ in 0..<count {
            let orientation: Orientation = Bool.random() ? .horizontal : .vertical
            let direction: Direction = Direction.allCases.randomElement() ?? .right
            let length = Int.random(in: 2...4)

            let row = Int.random(in: 0...(gridSize - (orientation == .vertical ? length : 1)))
            let col = Int.random(in: 0...(gridSize - (orientation == .horizontal ? length : 1)))

            sticks.append(
                Stick(
                    position: GridPosition(row, col),
                    length: length,
                    direction: direction,
                    orientation: orientation
                )
            )
        }

        return sticks
    }
}
