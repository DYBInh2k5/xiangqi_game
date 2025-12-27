import 'package:flame/game.dart';
import 'components/board.dart';

class XiangqiGame extends FlameGame {
  late Board board;
  
  @override
  Future<void> onLoad() async {
    board = Board();
    add(board);
  }
}