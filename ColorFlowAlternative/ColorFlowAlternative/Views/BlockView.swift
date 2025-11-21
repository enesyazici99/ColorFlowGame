//
//  BlockView.swift
//  ColorFlowAlternative
//

import SwiftUI

struct BlockView: View {
    let block: Block
    let blockSize: CGFloat
    let blockMargin: CGFloat
    let onTap: () -> Void

    var body: some View {
        ZStack {
            // Block background
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.purple)
                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 2)

            // Arrow icon
            Image(systemName: "arrow.up")
                .font(.system(size: blockSize * 0.5, weight: .bold))
                .foregroundColor(.white)
                .rotationEffect(.degrees(block.direction.rotationAngle))
        }
        .frame(width: blockSize, height: blockSize)
        .scaleEffect(block.isMoving ? 0.9 : 1.0)
        .opacity(block.isExiting ? 0 : 1)
        .animation(.easeOut(duration: block.isMoving ? 0.3 : 0.5), value: block.isMoving)
        .animation(.easeIn(duration: 0.5), value: block.isExiting)
        .onTapGesture {
            if !block.isMoving && !block.isExiting {
                onTap()
            }
        }
    }
}

struct BlockView_Previews: PreviewProvider {
    static var previews: some View {
        BlockView(
            block: Block(
                position: GridPosition(x: 0, y: 0),
                direction: .up
            ),
            blockSize: 40,
            blockMargin: 2,
            onTap: {}
        )
        .previewLayout(.sizeThatFits)
        .padding()
        .background(Color.gray)
    }
}
