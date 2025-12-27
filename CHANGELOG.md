# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2024-12-27

### Added
- Complete Chinese Chess (Xiangqi) game implementation
- Beautiful 3D piece design with gradients and shadows
- Wooden board texture with traditional markings
- Full rule validation for all piece types:
  - King (帥/將): Palace movement only
  - Advisor (仕/士): Diagonal palace movement
  - Elephant (相/象): Cannot cross river, diagonal 2-step movement
  - Horse (馬): L-shaped movement with blocking
  - Rook (車): Straight line movement
  - Cannon (炮/砲): Jumping capture mechanism
  - Pawn (兵/卒): Forward movement, sideways after crossing river
- Turn-based gameplay with player indicators
- Visual feedback for valid moves (green dots)
- Piece selection with yellow highlighting
- Traditional Chinese characters for all pieces
- Palace diagonal markings
- River boundary with "楚河漢界" text
- Professional UI panel with game information
- Cross-platform support (Web, Mobile, Desktop)

### Technical Features
- Built with Flutter and Flame engine
- Responsive design for all screen sizes
- Smooth animations and visual effects
- Clean architecture with separated components
- Comprehensive move validation system
- Real-time game state management

### Game Features
- Click to select pieces
- Visual indication of valid moves
- Piece capture mechanics
- Turn alternation system
- Traditional board layout
- Authentic Chinese Chess rules