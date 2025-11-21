# ColorFlowAlternative - Block Arrow Puzzle

A native iOS puzzle game built with SwiftUI, featuring arrow-based block movement mechanics.

## Game Description

Block Arrow Puzzle is a grid-based puzzle game where players must clear all blocks by moving them off the screen. Each block has an arrow indicating its movement direction. The challenge is to carefully move blocks without colliding them together.

### Gameplay Rules

- **Objective**: Clear all blocks from the grid by sending them off the screen
- **Movement**: Tap a block to move it in the direction of its arrow
- **Collisions**: If a block collides with another block, it counts as a mistake
- **Mistakes**: You have 3 mistakes per level - exceed this and it's game over
- **Victory**: Successfully remove all blocks to complete the level

### Level Progression

The game features progressively larger and more complex levels:
- Level 1: ~5x5 grid
- Level 2: ~7x7 grid
- Level 3: ~10x10 grid
- Level 4: ~15x15 grid
- Level 5+: ~20x20 grid

Grid sizes have slight randomization (±variance) to keep gameplay fresh.

### Level Generation Algorithm

Levels are guaranteed to be solvable using a reverse engineering approach:
1. Start with an empty grid
2. Place blocks at edge positions
3. Trace each block's path inward to find an empty cell
4. Assign the opposite direction to ensure the block can exit
5. This guarantees every level has at least one solution

## Features

### Core Gameplay
- ✅ Grid-based puzzle mechanics
- ✅ Directional arrow blocks (up, down, left, right)
- ✅ Collision detection
- ✅ Mistake tracking (3 strikes system)
- ✅ Progressive difficulty levels
- ✅ Smooth animations and visual feedback

### Level Designer
- ✅ Custom level creation tool
- ✅ Draw shapes by tapping and dragging
- ✅ Generate playable levels from custom shapes
- ✅ 20x20 designer grid

### User Experience
- ✅ Clean, minimal UI
- ✅ Audio feedback (success and error sounds)
- ✅ Level complete and game over screens
- ✅ Restart and next level options

## Technical Implementation

### Architecture

The game uses modern SwiftUI patterns:
- **ObservableObject**: `GameState` manages game logic and state
- **Identifiable**: `Block` structs with stable identities
- **Enum-based**: Type-safe direction handling
- **Pure Swift**: No external dependencies or game engines

### File Structure

```
ColorFlowAlternative/
├── ColorFlowAlternative/
│   ├── ColorFlowAlternativeApp.swift  # App entry point
│   ├── ContentView.swift              # Main game view
│   ├── Models/
│   │   ├── Block.swift                # Block data model
│   │   ├── Direction.swift            # Direction enum with helpers
│   │   └── GameState.swift            # Game state management
│   ├── Views/
│   │   ├── BlockView.swift            # Individual block UI
│   │   └── LevelDesignerView.swift    # Level designer UI
│   └── Utils/
│       └── LevelGenerator.swift       # Level generation logic
└── README.md
```

### Key Components

#### Models
- **Direction**: Enum with four cases (up, down, left, right) plus helper methods
- **GridPosition**: Simple x/y coordinate struct
- **Block**: Represents a game block with position, direction, and state flags
- **GameState**: Observable object managing the entire game state

#### Views
- **ContentView**: Main game screen with grid, blocks, and overlays
- **BlockView**: Renders individual blocks with arrow icons
- **LevelDesignerView**: Interactive grid for custom level creation

#### Utils
- **LevelGenerator**: Generates solvable levels using reverse pathfinding

### Animations

The game uses SwiftUI's built-in animation system:
- **Scale effects**: Blocks shrink slightly when moving
- **Opacity fades**: Blocks fade out when exiting
- **Position transitions**: Smooth movement between grid cells
- **Timing curves**: EaseOut for moves, EaseIn for exits

### Audio

System sounds provide tactile feedback:
- **Success**: High-pitched ascending tone (AudioServicesPlaySystemSound 1057)
- **Error**: Lower buzzer-like tone (AudioServicesPlaySystemSound 1053)

## How to Build and Run

### Prerequisites
- Xcode 15.0 or later
- iOS 17.0 or later
- macOS Sonoma or later

### Setup Instructions

1. **Create Xcode Project**:
   ```
   Open Xcode → Create a new project → iOS → App
   Product Name: ColorFlowAlternative
   Interface: SwiftUI
   Language: Swift
   ```

2. **Add Source Files**:
   - Copy all `.swift` files to your project
   - Maintain the folder structure (Models, Views, Utils)
   - Ensure all files are added to the target

3. **Build and Run**:
   - Select your target device (iPhone 15 Pro recommended)
   - Press `Cmd + R` to build and run
   - Or use the Product → Run menu

### Troubleshooting

- **Build errors**: Make sure all files are added to the correct target
- **Audio not working**: Check device volume and silent mode switch
- **Performance issues**: Try running on a physical device instead of simulator

## Comparison with Web Version

This iOS implementation maintains feature parity with the web version but uses native technologies:

| Feature | Web (React) | iOS (SwiftUI) |
|---------|------------|---------------|
| UI Framework | React + Tailwind | SwiftUI |
| State Management | useState/useEffect | @State/@Published |
| Animations | CSS transitions | SwiftUI animations |
| Audio | Web Audio API | AVFoundation |
| Rendering | DOM manipulation | UIKit/Metal |
| Performance | Good | Excellent (native) |

### Advantages of Native iOS

- **Better Performance**: Direct hardware access, GPU acceleration
- **Native Feel**: Platform-consistent UI and interactions
- **Offline Play**: No network required
- **App Store**: Distribution through official channels
- **Gestures**: Native touch handling and haptic feedback

## Future Enhancements

Potential features for future versions:
- [ ] Haptic feedback on moves and collisions
- [ ] Undo/redo system
- [ ] Level rating system (par moves)
- [ ] Leaderboards and achievements
- [ ] Dark mode support
- [ ] iPad optimization with larger grids
- [ ] Save/load custom levels
- [ ] Level sharing via URL schemes
- [ ] Tutorial/onboarding flow
- [ ] Background music

## License

This is a demonstration project created for educational purposes.

## Credits

Designed and implemented using SwiftUI, showcasing how web game concepts can be translated to native iOS apps without using traditional game engines.
