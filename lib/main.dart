import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'xiangqi_game.dart';

void main() {
  runApp(MaterialApp(
    home: GameWidget<XiangqiGame>.controlled(gameFactory: XiangqiGame.new),
  ));
}