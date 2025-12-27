import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

enum PieceType { king, advisor, elephant, horse, rook, cannon, pawn }
enum PieceColor { red, black }

class XiangqiPiece extends CircleComponent with TapCallbacks {
  final PieceType type;
  final PieceColor color;
  Vector2 boardPosition;
  bool isSelected = false;
  bool isHovered = false;
  Function(XiangqiPiece)? onPieceTapped;
  
  XiangqiPiece(this.type, this.color, this.boardPosition) : super(radius: 22); // Tăng kích thước
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    position = Vector2(
      boardPosition.x * 50 + 25, // Cập nhật theo cellSize mới
      boardPosition.y * 50 + 25,
    );
  }
  
  @override
  bool onTapDown(TapDownEvent event) {
    onPieceTapped?.call(this);
    return true;
  }
  
  @override
  void render(Canvas canvas) {
    // Vẽ shadow
    _drawShadow(canvas);
    
    // Vẽ quân cờ với gradient 3D
    _drawPiece3D(canvas);
    
    // Vẽ viền
    _drawBorder(canvas);
    
    // Vẽ chữ
    _drawPieceText(canvas);
    
    // Hiệu ứng selection
    if (isSelected) {
      _drawSelectionEffect(canvas);
    }
  }
  
  void _drawShadow(Canvas canvas) {
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(2, 2), radius, shadowPaint);
  }
  
  void _drawPiece3D(Canvas canvas) {
    // Gradient cho hiệu ứng 3D
    final gradient = RadialGradient(
      colors: color == PieceColor.red 
        ? [Colors.red.shade200, Colors.red.shade600, Colors.red.shade800]
        : [Colors.grey.shade300, Colors.grey.shade700, Colors.grey.shade900],
      stops: const [0.0, 0.7, 1.0],
    );
    
    final paint = Paint()
      ..shader = gradient.createShader(Rect.fromCircle(center: Offset.zero, radius: radius))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset.zero, radius, paint);
    
    // Highlight cho hiệu ứng 3D
    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(-radius * 0.3, -radius * 0.3), radius * 0.3, highlightPaint);
  }
  
  void _drawBorder(Canvas canvas) {
    final borderPaint = Paint()
      ..color = isSelected ? Colors.yellow.shade600 : Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = isSelected ? 4.0 : 2.5;
    
    canvas.drawCircle(Offset.zero, radius, borderPaint);
    
    // Inner border
    final innerBorderPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    
    canvas.drawCircle(Offset.zero, radius - 2, innerBorderPaint);
  }
  
  void _drawSelectionEffect(Canvas canvas) {
    final selectionPaint = Paint()
      ..color = Colors.yellow.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;
    
    canvas.drawCircle(Offset.zero, radius + 8, selectionPaint);
    
    // Pulsing effect
    final pulsePaint = Paint()
      ..color = Colors.yellow.withOpacity(0.1)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset.zero, radius + 12, pulsePaint);
  }
  
  void _drawPieceText(Canvas canvas) {
    String text = _getPieceText();
    
    // Shadow cho chữ
    final shadowTextPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.black54,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    shadowTextPainter.layout();
    shadowTextPainter.paint(canvas, Offset(
      -shadowTextPainter.width / 2 + 1,
      -shadowTextPainter.height / 2 + 1,
    ));
    
    // Chữ chính
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              offset: Offset(1, 1),
              blurRadius: 2,
              color: Colors.black54,
            ),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout();
    textPainter.paint(canvas, Offset(
      -textPainter.width / 2,
      -textPainter.height / 2,
    ));
  }
  
  String _getPieceText() {
    if (color == PieceColor.red) {
      switch (type) {
        case PieceType.king: return '帥';
        case PieceType.advisor: return '仕';
        case PieceType.elephant: return '相';
        case PieceType.horse: return '馬';
        case PieceType.rook: return '車';
        case PieceType.cannon: return '炮';
        case PieceType.pawn: return '兵';
      }
    } else {
      switch (type) {
        case PieceType.king: return '將';
        case PieceType.advisor: return '士';
        case PieceType.elephant: return '象';
        case PieceType.horse: return '馬';
        case PieceType.rook: return '車';
        case PieceType.cannon: return '砲';
        case PieceType.pawn: return '卒';
      }
    }
  }
}