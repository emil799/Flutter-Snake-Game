import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_snake_game/models/game_state.dart';
import 'package:flutter_snake_game/utils/constants.dart';

class GameGrid extends StatelessWidget {
  final List<Point> snake;
  final Point apple;

  const GameGrid({
    super.key,
    required this.snake,
    required this.apple,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate the maximum size the grid can take
        final double availableWidth = constraints.maxWidth;
        final double availableHeight = constraints.maxHeight;
        final double maxSize = max(min(availableWidth, availableHeight) * 0.9, 100.0);

        // Calculate cell size based on gridSize and spacing
        final double cellSize = max((maxSize - (Constants.gridSize * Constants.cellSpacing)) / Constants.gridSize, 2.0);

        return Container(
          width: maxSize,
          height: maxSize,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white30),
          ),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Constants.gridSize,
            ),
            itemCount: Constants.gridSize * Constants.gridSize,
            itemBuilder: (context, index) {
              final row = index ~/ Constants.gridSize;
              final col = index % Constants.gridSize;
              final isSnake = snake.any((segment) => segment.x == col && segment.y == row);
              final isApple = apple.x == col && apple.y == row;

              return Container(
                margin: EdgeInsets.all(Constants.cellSpacing / 2),
                decoration: BoxDecoration(
                  color: isSnake
                      ? Colors.greenAccent.shade400
                      : isApple
                      ? Colors.redAccent
                      : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(cellSize * 0.2),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
