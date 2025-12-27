# 🏮 中國象棋 (Chinese Chess / Xiangqi)

A beautiful and fully functional Chinese Chess game built with Flutter and Flame engine.

![Chinese Chess](https://img.shields.io/badge/Game-Chinese%20Chess-red)
![Flutter](https://img.shields.io/badge/Flutter-3.16+-blue)
![Flame](https://img.shields.io/badge/Flame-1.34+-orange)
![Platform](https://img.shields.io/badge/Platform-Web%20%7C%20Mobile%20%7C%20Desktop-green)

## ✨ Features

### 🎮 Complete Game Experience
- **Full Chinese Chess Rules** - All traditional Xiangqi rules implemented
- **Turn-based Gameplay** - Red moves first, alternating turns
- **Valid Move Indicators** - Green dots show possible moves
- **Piece Capture** - Eat opponent pieces according to rules
- **Beautiful 3D Pieces** - Gradient effects with shadows and highlights

### 🎨 Stunning Visual Design
- **Wooden Board Texture** - Realistic wood grain background
- **Traditional Chinese Characters** - Authentic piece symbols (帥將車馬炮兵士象)
- **Palace Markings** - Diagonal lines in the palace areas
- **River Boundary** - "楚河漢界" (Chu River Han Boundary) marking
- **Professional UI Panel** - Game status and instructions

### 🎯 Authentic Chess Rules
- **King (帥/將)**: Moves within palace, one step orthogonally
- **Advisor (仕/士)**: Moves within palace, one step diagonally  
- **Elephant (相/象)**: Cannot cross river, moves two steps diagonally
- **Horse (馬)**: L-shaped moves, can be blocked
- **Rook (車)**: Moves any distance orthogonally
- **Cannon (炮/砲)**: Moves like rook, captures by jumping over one piece
- **Pawn (兵/卒)**: Moves forward, can move sideways after crossing river

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.16 or higher)
- Dart SDK (3.10 or higher)
- Chrome browser (for web development)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/DYBInh2k5/xiangqi_game.git
   cd xiangqi_game
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the game**
   ```bash
   # For web
   flutter run -d chrome
   
   # For mobile (with device connected)
   flutter run
   
   # For desktop
   flutter run -d windows  # or macos/linux
   ```

## 🎲 How to Play

1. **Red moves first** - Click on any red piece to select it
2. **Green dots appear** - Showing all valid moves for the selected piece
3. **Click destination** - Move the piece to any green dot location
4. **Capture pieces** - Click on opponent pieces to capture them
5. **Turn alternates** - Game automatically switches between red and black

### Game Controls
- **Left Click**: Select piece / Move piece
- **Visual Feedback**: Selected pieces have yellow borders
- **Move Validation**: Only legal moves are allowed

## 🏗️ Project Structure

```
xiangqi_game/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── xiangqi_game.dart        # Main game class
│   └── components/
│       ├── board.dart           # Game board and logic
│       └── piece.dart           # Chess pieces
├── web/                         # Web platform files
├── android/                     # Android platform files
├── ios/                         # iOS platform files
└── pubspec.yaml                # Dependencies
```

## 🛠️ Technical Details

### Built With
- **Flutter** - UI framework
- **Flame** - 2D game engine
- **Dart** - Programming language

### Key Components
- `XiangqiGame` - Main game controller
- `Board` - Game board with move validation
- `XiangqiPiece` - Individual chess pieces
- `BoardRenderer` - Visual board rendering
- `GameUI` - User interface panel

### Game Logic Features
- Complete move validation for all piece types
- Turn management system
- Piece capture mechanics
- Palace and river boundary enforcement
- Visual feedback for valid moves

## 🎯 Game Rules Summary

### Objective
Capture the opponent's King (General) to win the game.

### Special Rules
- **Palace Restriction**: Kings and Advisors cannot leave the palace
- **River Boundary**: Elephants cannot cross the river
- **Cannon Jumping**: Cannons must jump over exactly one piece to capture
- **Pawn Promotion**: Pawns can move sideways only after crossing the river

## 🤝 Contributing

Contributions are welcome! Here are some ways you can help:

1. **Report bugs** - Create an issue for any bugs you find
2. **Suggest features** - Ideas for new features or improvements
3. **Submit PRs** - Fix bugs or implement new features
4. **Improve documentation** - Help make the docs better

### Development Setup
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📱 Platform Support

- ✅ **Web** - Runs in any modern browser
- ✅ **Android** - Native Android app
- ✅ **iOS** - Native iOS app  
- ✅ **Windows** - Native Windows desktop app
- ✅ **macOS** - Native macOS desktop app
- ✅ **Linux** - Native Linux desktop app

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Traditional Chinese Chess rules and gameplay
- Flutter and Flame communities for excellent documentation
- Chinese chess enthusiasts worldwide

## 📞 Contact

- **GitHub**: [@DYBInh2k5](https://github.com/DYBInh2k5)
- **Email**: binh.vd01500@sinhvien.hoasen.edu.vn

---

**Enjoy playing Chinese Chess! 🏮**

*Made with ❤️ using Flutter and Flame*