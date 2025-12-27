import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'piece.dart';

class Board extends Component {
  static const int rows = 10;
  static const int cols = 9;
  static const double cellSize = 50.0; // Tăng kích thước ô
  
  List<List<XiangqiPiece?>> pieces = List.generate(
    rows, 
    (i) => List.generate(cols, (j) => null)
  );
  
  XiangqiPiece? selectedPiece;
  Vector2? selectedPosition;
  PieceColor currentPlayer = PieceColor.red; // Đỏ đi trước
  List<Vector2> validMoves = []; // Hiển thị nước đi hợp lệ
  
  @override
  Future<void> onLoad() async {
    add(BoardRenderer(handleTap));
    add(GameUI()); // Thêm UI panel
    setupInitialPieces();
  }
  
  void handleTap(Vector2 position) {
    int col = (position.x / cellSize).floor();
    int row = (position.y / cellSize).floor();
    
    if (col < 0 || col >= cols || row < 0 || row >= rows) return;
    
    if (selectedPiece == null) {
      // Chọn quân cờ (chỉ quân của người chơi hiện tại)
      if (pieces[row][col] != null && pieces[row][col]!.color == currentPlayer) {
        selectedPiece = pieces[row][col];
        selectedPosition = Vector2(col.toDouble(), row.toDouble());
        selectedPiece!.isSelected = true;
        
        // Tính toán và hiển thị nước đi hợp lệ
        calculateValidMoves();
      }
    } else {
      // Di chuyển quân cờ
      if (isValidMove(selectedPosition!, Vector2(col.toDouble(), row.toDouble()))) {
        movePiece(selectedPosition!, Vector2(col.toDouble(), row.toDouble()));
        switchPlayer();
      }
      
      // Bỏ chọn
      selectedPiece!.isSelected = false;
      selectedPiece = null;
      selectedPosition = null;
      validMoves.clear();
    }
  }
  
  void calculateValidMoves() {
    validMoves.clear();
    if (selectedPiece == null || selectedPosition == null) return;
    
    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < cols; col++) {
        Vector2 to = Vector2(col.toDouble(), row.toDouble());
        if (isValidMove(selectedPosition!, to)) {
          validMoves.add(to);
        }
      }
    }
  }
  
  void switchPlayer() {
    currentPlayer = currentPlayer == PieceColor.red ? PieceColor.black : PieceColor.red;
  }
  
  void handlePieceTap(XiangqiPiece piece) {
    // Chỉ cho phép chọn quân của người chơi hiện tại
    if (piece.color != currentPlayer) return;
    
    if (selectedPiece == null) {
      // Chọn quân cờ
      selectedPiece = piece;
      selectedPosition = piece.boardPosition;
      piece.isSelected = true;
      calculateValidMoves();
    } else if (selectedPiece == piece) {
      // Bỏ chọn quân cờ hiện tại
      piece.isSelected = false;
      selectedPiece = null;
      selectedPosition = null;
      validMoves.clear();
    } else {
      // Di chuyển đến vị trí quân cờ khác (ăn quân)
      if (isValidMove(selectedPosition!, piece.boardPosition)) {
        movePiece(selectedPosition!, piece.boardPosition);
        switchPlayer();
      }
      
      // Bỏ chọn
      selectedPiece!.isSelected = false;
      selectedPiece = null;
      selectedPosition = null;
      validMoves.clear();
    }
  }
  
  bool isValidMove(Vector2 from, Vector2 to) {
    if (to.x < 0 || to.x >= cols || to.y < 0 || to.y >= rows) return false;
    
    XiangqiPiece? fromPiece = pieces[from.y.toInt()][from.x.toInt()];
    XiangqiPiece? toPiece = pieces[to.y.toInt()][to.x.toInt()];
    
    if (fromPiece == null) return false;
    
    // Không thể ăn quân cùng màu
    if (toPiece != null && fromPiece.color == toPiece.color) {
      return false;
    }
    
    // Kiểm tra nước đi hợp lệ theo từng loại quân
    return isValidPieceMove(fromPiece, from, to);
  }
  
  bool isValidPieceMove(XiangqiPiece piece, Vector2 from, Vector2 to) {
    int fromRow = from.y.toInt();
    int fromCol = from.x.toInt();
    int toRow = to.y.toInt();
    int toCol = to.x.toInt();
    
    switch (piece.type) {
      case PieceType.king:
        return isValidKingMove(piece.color, fromRow, fromCol, toRow, toCol);
      case PieceType.advisor:
        return isValidAdvisorMove(piece.color, fromRow, fromCol, toRow, toCol);
      case PieceType.elephant:
        return isValidElephantMove(piece.color, fromRow, fromCol, toRow, toCol);
      case PieceType.horse:
        return isValidHorseMove(fromRow, fromCol, toRow, toCol);
      case PieceType.rook:
        return isValidRookMove(fromRow, fromCol, toRow, toCol);
      case PieceType.cannon:
        return isValidCannonMove(fromRow, fromCol, toRow, toCol);
      case PieceType.pawn:
        return isValidPawnMove(piece.color, fromRow, fromCol, toRow, toCol);
    }
  }
  
  // Tướng/Sĩ: chỉ di chuyển trong cung đình, 1 ô theo 4 hướng
  bool isValidKingMove(PieceColor color, int fromRow, int fromCol, int toRow, int toCol) {
    // Kiểm tra trong cung đình
    if (color == PieceColor.red) {
      if (toRow < 7 || toRow > 9 || toCol < 3 || toCol > 5) return false;
    } else {
      if (toRow < 0 || toRow > 2 || toCol < 3 || toCol > 5) return false;
    }
    
    // Chỉ di chuyển 1 ô theo 4 hướng
    int rowDiff = (toRow - fromRow).abs();
    int colDiff = (toCol - fromCol).abs();
    return (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1);
  }
  
  // Sĩ: chỉ di chuyển trong cung đình, đường chéo 1 ô
  bool isValidAdvisorMove(PieceColor color, int fromRow, int fromCol, int toRow, int toCol) {
    // Kiểm tra trong cung đình
    if (color == PieceColor.red) {
      if (toRow < 7 || toRow > 9 || toCol < 3 || toCol > 5) return false;
    } else {
      if (toRow < 0 || toRow > 2 || toCol < 3 || toCol > 5) return false;
    }
    
    // Chỉ di chuyển đường chéo 1 ô
    int rowDiff = (toRow - fromRow).abs();
    int colDiff = (toCol - fromCol).abs();
    return rowDiff == 1 && colDiff == 1;
  }
  
  // Tượng/Voi: không qua sông, đường chéo 2 ô, không bị chặn
  bool isValidElephantMove(PieceColor color, int fromRow, int fromCol, int toRow, int toCol) {
    // Không qua sông
    if (color == PieceColor.red && toRow < 5) return false;
    if (color == PieceColor.black && toRow > 4) return false;
    
    // Đường chéo 2 ô
    int rowDiff = toRow - fromRow;
    int colDiff = toCol - fromCol;
    if (rowDiff.abs() != 2 || colDiff.abs() != 2) return false;
    
    // Kiểm tra chặn tượng
    int blockRow = fromRow + rowDiff ~/ 2;
    int blockCol = fromCol + colDiff ~/ 2;
    return pieces[blockRow][blockCol] == null;
  }
  
  // Mã: đi chữ L, không bị chặn chân
  bool isValidHorseMove(int fromRow, int fromCol, int toRow, int toCol) {
    int rowDiff = (toRow - fromRow).abs();
    int colDiff = (toCol - fromCol).abs();
    
    // Đi chữ L
    if (!((rowDiff == 2 && colDiff == 1) || (rowDiff == 1 && colDiff == 2))) {
      return false;
    }
    
    // Kiểm tra chặn chân mã
    int blockRow = fromRow;
    int blockCol = fromCol;
    
    if (rowDiff == 2) {
      blockRow = fromRow + (toRow > fromRow ? 1 : -1);
    } else {
      blockCol = fromCol + (toCol > fromCol ? 1 : -1);
    }
    
    return pieces[blockRow][blockCol] == null;
  }
  
  // Xe: đi thẳng, không bị chặn
  bool isValidRookMove(int fromRow, int fromCol, int toRow, int toCol) {
    // Phải đi thẳng
    if (fromRow != toRow && fromCol != toCol) return false;
    
    // Kiểm tra đường đi có bị chặn không
    if (fromRow == toRow) {
      int start = fromCol < toCol ? fromCol + 1 : toCol + 1;
      int end = fromCol < toCol ? toCol : fromCol;
      for (int col = start; col < end; col++) {
        if (pieces[fromRow][col] != null) return false;
      }
    } else {
      int start = fromRow < toRow ? fromRow + 1 : toRow + 1;
      int end = fromRow < toRow ? toRow : fromRow;
      for (int row = start; row < end; row++) {
        if (pieces[row][fromCol] != null) return false;
      }
    }
    
    return true;
  }
  
  // Pháo: đi thẳng, ăn quân phải có 1 quân chắn
  bool isValidCannonMove(int fromRow, int fromCol, int toRow, int toCol) {
    // Phải đi thẳng
    if (fromRow != toRow && fromCol != toCol) return false;
    
    int jumpCount = 0;
    
    if (fromRow == toRow) {
      int start = fromCol < toCol ? fromCol + 1 : toCol + 1;
      int end = fromCol < toCol ? toCol : fromCol;
      for (int col = start; col < end; col++) {
        if (pieces[fromRow][col] != null) jumpCount++;
      }
    } else {
      int start = fromRow < toRow ? fromRow + 1 : toRow + 1;
      int end = fromRow < toRow ? toRow : fromRow;
      for (int row = start; row < end; row++) {
        if (pieces[row][fromCol] != null) jumpCount++;
      }
    }
    
    // Nếu ăn quân thì phải có đúng 1 quân chắn, nếu không ăn thì không có quân chắn
    XiangqiPiece? targetPiece = pieces[toRow][toCol];
    if (targetPiece != null) {
      return jumpCount == 1; // Ăn quân cần 1 quân chắn
    } else {
      return jumpCount == 0; // Di chuyển không cần quân chắn
    }
  }
  
  // Tốt: đi thẳng 1 ô, qua sông mới được đi ngang
  bool isValidPawnMove(PieceColor color, int fromRow, int fromCol, int toRow, int toCol) {
    int rowDiff = toRow - fromRow;
    int colDiff = (toCol - fromCol).abs();
    
    if (color == PieceColor.red) {
      // Tốt đỏ đi lên (giảm row)
      if (rowDiff > 0) return false; // Không được lùi
      
      if (fromRow > 4) {
        // Chưa qua sông, chỉ đi thẳng
        return rowDiff == -1 && colDiff == 0;
      } else {
        // Đã qua sông, có thể đi ngang
        return (rowDiff == -1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1);
      }
    } else {
      // Tốt đen đi xuống (tăng row)
      if (rowDiff < 0) return false; // Không được lùi
      
      if (fromRow < 5) {
        // Chưa qua sông, chỉ đi thẳng
        return rowDiff == 1 && colDiff == 0;
      } else {
        // Đã qua sông, có thể đi ngang
        return (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1);
      }
    }
  }
  
  void movePiece(Vector2 from, Vector2 to) {
    XiangqiPiece? piece = pieces[from.y.toInt()][from.x.toInt()];
    XiangqiPiece? capturedPiece = pieces[to.y.toInt()][to.x.toInt()];
    
    if (piece != null) {
      // Xóa quân bị ăn
      if (capturedPiece != null) {
        remove(capturedPiece);
      }
      
      // Di chuyển quân
      pieces[from.y.toInt()][from.x.toInt()] = null;
      pieces[to.y.toInt()][to.x.toInt()] = piece;
      
      // Cập nhật vị trí hiển thị
      piece.position = Vector2(to.x * cellSize + cellSize/2, to.y * cellSize + cellSize/2);
      piece.boardPosition = to;
    }
  }
  
  void setupInitialPieces() {
    // Quân đỏ (dưới)
    pieces[9][4] = XiangqiPiece(PieceType.king, PieceColor.red, Vector2(4.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][3] = XiangqiPiece(PieceType.advisor, PieceColor.red, Vector2(3.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][5] = XiangqiPiece(PieceType.advisor, PieceColor.red, Vector2(5.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][2] = XiangqiPiece(PieceType.elephant, PieceColor.red, Vector2(2.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][6] = XiangqiPiece(PieceType.elephant, PieceColor.red, Vector2(6.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][0] = XiangqiPiece(PieceType.rook, PieceColor.red, Vector2(0.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][8] = XiangqiPiece(PieceType.rook, PieceColor.red, Vector2(8.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][1] = XiangqiPiece(PieceType.horse, PieceColor.red, Vector2(1.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[9][7] = XiangqiPiece(PieceType.horse, PieceColor.red, Vector2(7.0, 9.0))..onPieceTapped = handlePieceTap;
    pieces[7][1] = XiangqiPiece(PieceType.cannon, PieceColor.red, Vector2(1.0, 7.0))..onPieceTapped = handlePieceTap;
    pieces[7][7] = XiangqiPiece(PieceType.cannon, PieceColor.red, Vector2(7.0, 7.0))..onPieceTapped = handlePieceTap;
    
    // Tốt đỏ
    for (int i = 0; i < 9; i += 2) {
      pieces[6][i] = XiangqiPiece(PieceType.pawn, PieceColor.red, Vector2(i.toDouble(), 6.0))..onPieceTapped = handlePieceTap;
    }
    
    // Quân đen (trên)
    pieces[0][4] = XiangqiPiece(PieceType.king, PieceColor.black, Vector2(4.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][3] = XiangqiPiece(PieceType.advisor, PieceColor.black, Vector2(3.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][5] = XiangqiPiece(PieceType.advisor, PieceColor.black, Vector2(5.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][2] = XiangqiPiece(PieceType.elephant, PieceColor.black, Vector2(2.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][6] = XiangqiPiece(PieceType.elephant, PieceColor.black, Vector2(6.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][0] = XiangqiPiece(PieceType.rook, PieceColor.black, Vector2(0.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][8] = XiangqiPiece(PieceType.rook, PieceColor.black, Vector2(8.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][1] = XiangqiPiece(PieceType.horse, PieceColor.black, Vector2(1.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[0][7] = XiangqiPiece(PieceType.horse, PieceColor.black, Vector2(7.0, 0.0))..onPieceTapped = handlePieceTap;
    pieces[2][1] = XiangqiPiece(PieceType.cannon, PieceColor.black, Vector2(1.0, 2.0))..onPieceTapped = handlePieceTap;
    pieces[2][7] = XiangqiPiece(PieceType.cannon, PieceColor.black, Vector2(7.0, 2.0))..onPieceTapped = handlePieceTap;
    
    // Tốt đen
    for (int i = 0; i < 9; i += 2) {
      pieces[3][i] = XiangqiPiece(PieceType.pawn, PieceColor.black, Vector2(i.toDouble(), 3.0))..onPieceTapped = handlePieceTap;
    }
    
    // Thêm quân cờ vào game
    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < cols; col++) {
        if (pieces[row][col] != null) {
          add(pieces[row][col]!);
        }
      }
    }
  }
}

class BoardRenderer extends RectangleComponent with TapCallbacks {
  final Function(Vector2) onBoardTapped;
  
  BoardRenderer(this.onBoardTapped) : super(
    size: Vector2(Board.cols * Board.cellSize, Board.rows * Board.cellSize),
  );
  
  @override
  void render(Canvas canvas) {
    // Vẽ nền gỗ
    _drawWoodBackground(canvas);
    
    // Vẽ lưới
    _drawGrid(canvas);
    
    // Vẽ cung đình
    _drawPalace(canvas, 0); // Cung đen
    _drawPalace(canvas, 7); // Cung đỏ
    
    // Vẽ sông
    _drawRiver(canvas);
    
    // Vẽ nước đi hợp lệ
    _drawValidMoves(canvas);
  }
  
  void _drawWoodBackground(Canvas canvas) {
    // Nền gỗ với gradient
    final woodGradient = LinearGradient(
      colors: [
        Colors.brown.shade200,
        Colors.brown.shade300,
        Colors.brown.shade400,
        Colors.brown.shade300,
      ],
      stops: const [0.0, 0.3, 0.7, 1.0],
    );
    
    final paint = Paint()
      ..shader = woodGradient.createShader(
        Rect.fromLTWH(0, 0, size.x, size.y)
      );
    
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      paint,
    );
    
    // Vẽ vân gỗ
    _drawWoodGrain(canvas);
  }
  
  void _drawWoodGrain(Canvas canvas) {
    final grainPaint = Paint()
      ..color = Colors.brown.shade500.withOpacity(0.3)
      ..strokeWidth = 1.0;
    
    for (int i = 0; i < size.y; i += 8) {
      canvas.drawLine(
        Offset(0, i.toDouble()),
        Offset(size.x, i.toDouble()),
        grainPaint,
      );
    }
  }
  
  void _drawGrid(Canvas canvas) {
    final linePaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 2.0;
    
    // Vẽ đường dọc
    for (int i = 0; i <= Board.cols; i++) {
      double x = i * Board.cellSize;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.y),
        linePaint,
      );
    }
    
    // Vẽ đường ngang
    for (int i = 0; i <= Board.rows; i++) {
      double y = i * Board.cellSize;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.x, y),
        linePaint,
      );
    }
  }
  
  void _drawValidMoves(Canvas canvas) {
    final board = findParent<Board>();
    if (board == null) return;
    
    final validMovePaint = Paint()
      ..color = Colors.green.withOpacity(0.5)
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    
    for (Vector2 move in board.validMoves) {
      double x = move.x * Board.cellSize + Board.cellSize / 2;
      double y = move.y * Board.cellSize + Board.cellSize / 2;
      
      canvas.drawCircle(Offset(x, y), 8, validMovePaint);
      canvas.drawCircle(Offset(x, y), 8, borderPaint);
    }
  }
  
  void _drawPalace(Canvas canvas, int startRow) {
    final palacePaint = Paint()
      ..color = Colors.red.shade800
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;
    
    double startY = startRow * Board.cellSize;
    double startX = 3 * Board.cellSize;
    double endX = 5 * Board.cellSize;
    double endY = startY + 2 * Board.cellSize;
    
    // Vẽ đường chéo cung đình với hiệu ứng đẹp
    canvas.drawLine(Offset(startX, startY), Offset(endX, endY), palacePaint);
    canvas.drawLine(Offset(endX, startY), Offset(startX, endY), palacePaint);
    
    // Vẽ viền cung đình
    final palaceBorderPaint = Paint()
      ..color = Colors.red.shade600
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;
    
    canvas.drawRect(
      Rect.fromLTWH(startX, startY, endX - startX, endY - startY),
      palaceBorderPaint,
    );
  }
  
  void _drawRiver(Canvas canvas) {
    // Gradient cho sông
    final riverGradient = LinearGradient(
      colors: [
        Colors.blue.shade50,
        Colors.blue.shade100,
        Colors.blue.shade200,
        Colors.blue.shade100,
        Colors.blue.shade50,
      ],
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
    );
    
    final riverPaint = Paint()
      ..shader = riverGradient.createShader(
        Rect.fromLTWH(0, 4 * Board.cellSize, size.x, Board.cellSize)
      );
    
    // Vẽ sông ở giữa bàn cờ (hàng 4-5)
    canvas.drawRect(
      Rect.fromLTWH(0, 4 * Board.cellSize, size.x, Board.cellSize),
      riverPaint,
    );
    
    // Vẽ viền sông
    final riverBorderPaint = Paint()
      ..color = Colors.blue.shade300
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    
    canvas.drawLine(
      Offset(0, 4 * Board.cellSize),
      Offset(size.x, 4 * Board.cellSize),
      riverBorderPaint,
    );
    canvas.drawLine(
      Offset(0, 5 * Board.cellSize),
      Offset(size.x, 5 * Board.cellSize),
      riverBorderPaint,
    );
    
    // Vẽ chữ "楚河漢界" đẹp hơn
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '楚河 ═══ 漢界',
        style: TextStyle(
          color: Colors.blue,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              offset: Offset(1, 1),
              blurRadius: 2,
              color: Colors.white,
            ),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout();
    textPainter.paint(canvas, Offset(
      (size.x - textPainter.width) / 2,
      4.35 * Board.cellSize,
    ));
  }
  
  @override
  bool onTapDown(TapDownEvent event) {
    onBoardTapped(event.localPosition);
    return true;
  }
}

// UI Panel bên cạnh
class GameUI extends Component {
  @override
  void render(Canvas canvas) {
    final panelPaint = Paint()
      ..color = Colors.brown.shade100
      ..style = PaintingStyle.fill;
    
    // Vẽ panel bên phải
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(Board.cols * Board.cellSize + 20, 0, 200, Board.rows * Board.cellSize),
        const Radius.circular(10),
      ),
      panelPaint,
    );
    
    // Vẽ viền panel
    final borderPaint = Paint()
      ..color = Colors.brown.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(Board.cols * Board.cellSize + 20, 0, 200, Board.rows * Board.cellSize),
        const Radius.circular(10),
      ),
      borderPaint,
    );
    
    _drawGameInfo(canvas);
  }
  
  void _drawGameInfo(Canvas canvas) {
    final board = findParent<Board>();
    if (board == null) return;
    
    double startX = Board.cols * Board.cellSize + 30;
    double startY = 20;
    
    // Tiêu đề
    _drawText(canvas, '中國象棋', startX, startY, 20, Colors.red.shade800, FontWeight.bold);
    
    // Lượt chơi hiện tại
    String currentPlayerText = board.currentPlayer == PieceColor.red ? '紅方行棋' : '黑方行棋';
    Color playerColor = board.currentPlayer == PieceColor.red ? Colors.red : Colors.black;
    _drawText(canvas, currentPlayerText, startX, startY + 50, 16, playerColor, FontWeight.bold);
    
    // Hướng dẫn
    _drawText(canvas, '遊戲說明:', startX, startY + 100, 14, Colors.black87, FontWeight.bold);
    _drawText(canvas, '• 點擊選擇棋子', startX, startY + 125, 12, Colors.black54, FontWeight.normal);
    _drawText(canvas, '• 綠點顯示可走位置', startX, startY + 145, 12, Colors.black54, FontWeight.normal);
    _drawText(canvas, '• 紅方先行', startX, startY + 165, 12, Colors.black54, FontWeight.normal);
    
    // Quân cờ đã bị ăn (placeholder)
    _drawText(canvas, '被吃棋子:', startX, startY + 200, 14, Colors.black87, FontWeight.bold);
  }
  
  void _drawText(Canvas canvas, String text, double x, double y, double fontSize, Color color, FontWeight weight) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          shadows: const [
            Shadow(
              offset: Offset(0.5, 0.5),
              blurRadius: 1,
              color: Colors.white54,
            ),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout();
    textPainter.paint(canvas, Offset(x, y));
  }
}