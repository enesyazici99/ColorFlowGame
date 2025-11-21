//
//  LevelDesignerView.swift
//  ColorFlowAlternative
//

import SwiftUI

struct LevelDesignerView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedCells = Set<GridPosition>()
    @State private var isDrawing = false

    let gridSize = 20
    let cellSize: CGFloat = 30
    let cellMargin: CGFloat = 2

    let onGenerate: ([GridPosition]) -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.75)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                // Header
                HStack {
                    Text("Level Designer")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Spacer()

                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)

                Text("Tap and drag to draw a shape")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                // Grid
                ZStack {
                    Color.gray.opacity(0.2)
                        .cornerRadius(12)

                    LazyVGrid(columns: Array(repeating: GridItem(.fixed(cellSize), spacing: cellMargin), count: gridSize), spacing: cellMargin) {
                        ForEach(0..<gridSize, id: \.self) { y in
                            ForEach(0..<gridSize, id: \.self) { x in
                                let position = GridPosition(x: x, y: y)
                                let isSelected = selectedCells.contains(position)

                                RoundedRectangle(cornerRadius: 4)
                                    .fill(isSelected ? Color.purple : Color.gray.opacity(0.3))
                                    .frame(width: cellSize - cellMargin, height: cellSize - cellMargin)
                                    .gesture(
                                        DragGesture(minimumDistance: 0)
                                            .onChanged { _ in
                                                if isDrawing {
                                                    selectedCells.insert(position)
                                                }
                                            }
                                    )
                                    .onTapGesture {
                                        isDrawing = true
                                        if selectedCells.contains(position) {
                                            selectedCells.remove(position)
                                        } else {
                                            selectedCells.insert(position)
                                        }
                                    }
                            }
                        }
                    }
                    .padding()
                }
                .frame(width: CGFloat(gridSize) * cellSize + 40, height: CGFloat(gridSize) * cellSize + 40)

                // Buttons
                HStack(spacing: 16) {
                    Button(action: handleClear) {
                        Text("Clear")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }

                    Button(action: handleGenerate) {
                        Text("Generate Level (\(selectedCells.count) blocks)")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(selectedCells.isEmpty ? Color.gray.opacity(0.3) : Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .disabled(selectedCells.isEmpty)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .gesture(
            DragGesture(minimumDistance: 0)
                .onEnded { _ in
                    isDrawing = false
                }
        )
    }

    private func handleClear() {
        selectedCells.removeAll()
    }

    private func handleGenerate() {
        let cells = Array(selectedCells)
        onGenerate(cells)
        dismiss()
    }
}

struct LevelDesignerView_Previews: PreviewProvider {
    static var previews: some View {
        LevelDesignerView { _ in }
    }
}
