//
//  GameEngine.swift
//  ColorFlow
//
//  Oyun mantığını yöneten ViewModel - Çarpışma algoritması dahil
//

import Foundation
import SwiftUI

class GameEngine: ObservableObject {
    @Published var level: Level
    @Published var sticks: [Stick]
    @Published var moveCount: Int = 0
    @Published var isLevelComplete: Bool = false
    @Published var shakingStickId: UUID? = nil
    @Published var exitingStickIds: Set<UUID> = []

    private var moveHistory: [[Stick]] = []

    init(level: Level) {
        self.level = level
        self.sticks = level.sticks
    }

    // MARK: - Core Game Logic

    /// Çubuğa dokunulduğunda çağrılır - Otomatik hareket
    func attemptMove(stickId: UUID) {
        guard let index = sticks.firstIndex(where: { $0.id == stickId }),
              !sticks[index].hasExited else { return }

        let stick = sticks[index]

        // Hareket geçmişini kaydet (undo için)
        saveState()

        // Hedef pozisyonu hesapla (sonuna kadar git)
        let targetPosition = calculateTargetPosition(for: stick)

        // Çarpışma kontrolü
        if let collision = checkCollision(for: stick, targetPosition: targetPosition) {
            // Çarpışma var - Shake animasyonu ve geri dön
            handleCollision(stickId: stickId)
            return
        }

        // Hareket geçerli
        performMove(stickIndex: index, targetPosition: targetPosition)
        moveCount += 1

        // Seviye tamamlandı mı kontrol et
        checkLevelCompletion()
    }

    /// Çubuğun gidebileceği en uzak pozisyonu hesapla
    private func calculateTargetPosition(for stick: Stick) -> GridPosition {
        var current = stick.position
        var steps = 0

        // İleri doğru adım adım ilerle
        while true {
            let next = current.moved(in: stick.direction, by: 1)

            // Grid sınırını geçti mi?
            if !next.isValid(gridRows: level.gridRows, gridCols: level.gridCols) {
                // Grid dışına çıkacak - bu geçerli bir çıkış
                return current
            }

            // Başka bir çubuğa çarpar mı?
            let testStick = Stick(
                id: stick.id,
                position: next,
                length: stick.length,
                direction: stick.direction,
                orientation: stick.orientation,
                type: stick.type,
                color: stick.color
            )

            if hasCollisionWithOtherSticks(testStick) {
                // Çarpışma var - bir önceki pozisyon hedef
                return current
            }

            current = next
            steps += 1
        }
    }

    /// Çarpışma kontrolü - hedef pozisyonda başka çubuk var mı?
    private func checkCollision(for stick: Stick, targetPosition: GridPosition) -> Stick? {
        let movedStick = Stick(
            id: stick.id,
            position: targetPosition,
            length: stick.length,
            direction: stick.direction,
            orientation: stick.orientation,
            type: stick.type,
            color: stick.color
        )

        let movedPositions = Set(movedStick.occupiedPositions())

        for otherStick in sticks where otherStick.id != stick.id && !otherStick.hasExited {
            let otherPositions = Set(otherStick.occupiedPositions())
            if !movedPositions.isDisjoint(with: otherPositions) {
                return otherStick
            }
        }

        return nil
    }

    /// Başka çubuklarla çarpışma kontrolü
    private func hasCollisionWithOtherSticks(_ stick: Stick) -> Bool {
        let positions = Set(stick.occupiedPositions())

        for otherStick in sticks where otherStick.id != stick.id && !otherStick.hasExited {
            let otherPositions = Set(otherStick.occupiedPositions())
            if !positions.isDisjoint(with: otherPositions) {
                return true
            }
        }

        return false
    }

    /// Çarpışma durumunda shake animasyonu
    private func handleCollision(stickId: UUID) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.3)) {
            shakingStickId = stickId
        }

        // Haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()

        // Shake'i temizle
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            withAnimation {
                self.shakingStickId = nil
            }
        }
    }

    /// Hareketi gerçekleştir
    private func performMove(stickIndex: Int, targetPosition: GridPosition) {
        // Grid dışına çıkacak mı kontrol et
        let testStick = Stick(
            id: sticks[stickIndex].id,
            position: targetPosition.moved(in: sticks[stickIndex].direction, by: 1),
            length: sticks[stickIndex].length,
            direction: sticks[stickIndex].direction,
            orientation: sticks[stickIndex].orientation,
            type: sticks[stickIndex].type,
            color: sticks[stickIndex].color
        )

        let willExit = !testStick.occupiedPositions().allSatisfy {
            $0.isValid(gridRows: level.gridRows, gridCols: level.gridCols)
        }

        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            sticks[stickIndex].position = targetPosition

            if willExit {
                // Çubuk çıkış yapacak
                exitingStickIds.insert(sticks[stickIndex].id)

                // Hafif gecikme ile çıkış işareti
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.easeOut(duration: 0.4)) {
                        self.sticks[stickIndex].hasExited = true
                    }
                }
            }
        }

        // Success haptic
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    /// Durumu kaydet (undo için)
    private func saveState() {
        moveHistory.append(sticks)

        // Max 50 hamle geçmişi tut (memory için)
        if moveHistory.count > 50 {
            moveHistory.removeFirst()
        }
    }

    /// Undo işlemi
    func undoLastMove() {
        guard !moveHistory.isEmpty else { return }

        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            sticks = moveHistory.removeLast()
            exitingStickIds.removeAll()
            moveCount = max(0, moveCount - 1)
        }

        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    /// Seviye tamamlandı mı kontrol et
    private func checkLevelCompletion() {
        // Tüm çubuklar çıktı mı?
        let allExited = sticks.allSatisfy { $0.hasExited }

        if allExited {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation {
                    self.isLevelComplete = true
                }

                let generator = UINotificationFeedbackGenerator()
                generator.notificationOccurred(.success)
            }
        }
    }

    /// Seviyeyi sıfırla
    func resetLevel() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            sticks = level.sticks
            moveCount = 0
            isLevelComplete = false
            shakingStickId = nil
            exitingStickIds.removeAll()
            moveHistory.removeAll()
        }
    }

    /// Yeni seviye yükle
    func loadLevel(_ newLevel: Level) {
        level = newLevel
        resetLevel()
    }
}
