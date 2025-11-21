//
//  ContentView.swift
//  ColorFlowAlternative
//

import SwiftUI
import AVFoundation

struct ContentView: View {
    @StateObject private var gameState: GameState
    @State private var showDesigner = false

    let blockSize: CGFloat = 40
    let blockMargin: CGFloat = 2

    init() {
        let (blocks, width, height) = LevelGenerator.generateLevel(number: 1)
        _gameState = StateObject(wrappedValue: GameState(
            blocks: blocks,
            gridWidth: width,
            gridHeight: height,
            level: 1
        ))
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.black
                    .ignoresSafeArea()

                // Game area
                ZStack {
                    ForEach(gameState.blocks) { block in
                        BlockView(
                            block: block,
                            blockSize: blockSize,
                            blockMargin: blockMargin,
                            onTap: { handleBlockTap(block) }
                        )
                        .offset(
                            x: calculateBlockOffset(
                                block: block,
                                screenSize: geometry.size
                            ).x,
                            y: calculateBlockOffset(
                                block: block,
                                screenSize: geometry.size
                            ).y
                        )
                        .animation(.easeOut(duration: 0.3), value: block.position)
                    }
                }

                // Header
                VStack {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Block Arrow Puzzle")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)

                            Text("Level \(gameState.level == 0 ? "Custom" : "\(gameState.level)") • Mistakes: \(gameState.mistakes)/\(gameState.maxMistakes)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        HStack(spacing: 12) {
                            Button(action: handleRestart) {
                                Text("Restart")
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.gray.opacity(0.3))
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }

                            Button(action: { showDesigner = true }) {
                                Text("Designer")
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.purple)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding()

                    Spacer()
                }

                // Game Over Overlay
                if gameState.isGameOver {
                    ZStack {
                        Color.black.opacity(0.75)
                            .ignoresSafeArea()

                        VStack(spacing: 20) {
                            Text("Game Over!")
                                .font(.system(size: 48, weight: .bold))
                                .foregroundColor(.red)

                            Text("You made too many mistakes")
                                .font(.title3)
                                .foregroundColor(.white)

                            Button(action: handleRestart) {
                                Text("Try Again")
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 32)
                                    .padding(.vertical, 16)
                                    .background(Color.purple)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(20)
                    }
                }

                // Level Complete Overlay
                if gameState.isLevelComplete {
                    ZStack {
                        Color.black.opacity(0.75)
                            .ignoresSafeArea()

                        VStack(spacing: 20) {
                            Text("Level Complete!")
                                .font(.system(size: 48, weight: .bold))
                                .foregroundColor(.green)

                            Text("Great job!")
                                .font(.title2)
                                .foregroundColor(.white)

                            Text("Mistakes: \(gameState.mistakes)/\(gameState.maxMistakes)")
                                .font(.title3)
                                .foregroundColor(.gray)

                            Button(action: handleNextLevel) {
                                Text("Next Level")
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 32)
                                    .padding(.vertical, 16)
                                    .background(Color.purple)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(20)
                    }
                }
            }
            .sheet(isPresented: $showDesigner) {
                LevelDesignerView { selectedCells in
                    handleGenerateCustomLevel(selectedCells)
                }
            }
        }
    }

    // MARK: - Helper Methods

    private func calculateBlockOffset(block: Block, screenSize: CGSize) -> CGPoint {
        let cellSize = blockSize + blockMargin
        let gridWidth = CGFloat(gameState.gridWidth) * cellSize
        let gridHeight = CGFloat(gameState.gridHeight) * cellSize

        let offsetX = (screenSize.width - gridWidth) / 2
        let offsetY = (screenSize.height - gridHeight) / 2

        return CGPoint(
            x: offsetX + CGFloat(block.x) * cellSize,
            y: offsetY + CGFloat(block.y) * cellSize
        )
    }

    private func handleBlockTap(_ block: Block) {
        guard !gameState.isGameOver && !gameState.isLevelComplete else { return }
        guard !block.isMoving && !block.isExiting else { return }

        let nextPosition = block.direction.nextPosition(from: block.position)

        // Check if out of bounds (success)
        if gameState.isOutOfBounds(nextPosition) {
            playSuccessSound()

            // Mark as exiting
            var updatedBlock = block
            updatedBlock.isExiting = true
            gameState.updateBlock(updatedBlock)

            // Remove after animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                gameState.removeBlock(withId: block.id)
                gameState.checkLevelComplete()
            }
            return
        }

        // Check for collision
        if let _ = gameState.blockAt(nextPosition) {
            playErrorSound()
            gameState.addMistake()

            // Shake animation
            var updatedBlock = block
            updatedBlock.isMoving = true
            gameState.updateBlock(updatedBlock)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                var resetBlock = block
                resetBlock.isMoving = false
                gameState.updateBlock(resetBlock)
            }
            return
        }

        // Valid move
        var updatedBlock = block
        updatedBlock.position = nextPosition
        updatedBlock.isMoving = true
        gameState.updateBlock(updatedBlock)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            if var currentBlock = gameState.block(withId: block.id) {
                currentBlock.isMoving = false
                gameState.updateBlock(currentBlock)
            }
        }
    }

    private func handleNextLevel() {
        let nextLevel = gameState.level + 1
        let (blocks, width, height) = LevelGenerator.generateLevel(number: nextLevel)

        gameState.blocks = blocks
        gameState.gridWidth = width
        gameState.gridHeight = height
        gameState.level = nextLevel
        gameState.resetMistakes()
    }

    private func handleRestart() {
        let (blocks, width, height) = LevelGenerator.generateLevel(number: gameState.level)

        gameState.blocks = blocks
        gameState.gridWidth = width
        gameState.gridHeight = height
        gameState.resetMistakes()
    }

    private func handleGenerateCustomLevel(_ selectedCells: [GridPosition]) {
        let (blocks, width, height) = LevelGenerator.generateFromShape(selectedCells: selectedCells)

        gameState.blocks = blocks
        gameState.gridWidth = width
        gameState.gridHeight = height
        gameState.level = 0 // Custom level
        gameState.resetMistakes()
    }

    // MARK: - Audio

    private func playSuccessSound() {
        AudioServicesPlaySystemSound(1057) // System sound for success
    }

    private func playErrorSound() {
        AudioServicesPlaySystemSound(1053) // System sound for error
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
