import 'dart:math';
import 'package:flutter_snake_game/utils/constants.dart';

class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Point &&
              runtimeType == other.runtimeType &&
              x == other.x &&
              y == other.y;

  @override
  int get hashCode => x.hashCode ^ y.hashCode;
}

class GameState {
  late List<Point> snake;
  late Point apple;
  late Direction currentDirection;
  late Direction lastDirection;
  int currentScore = 0;
  int bestScore = 0;
  bool isGameOver = false;
  bool isGameRunning = false;

  GameState({required this.bestScore});

  void startGame() {
    snake = [const Point(8, 8)];
    currentDirection = Direction.right;
    lastDirection = Direction.right;
    currentScore = 0;
    isGameOver = false;
    isGameRunning = true;
    _generateApple();
  }

  void updateDirection(Direction direction) {
    currentDirection = direction;
    lastDirection = direction;
  }

  void moveSnake() {
    if (!isGameRunning || isGameOver) return;

    final newSnake = List<Point>.from(snake);
    final head = Point(
      (newSnake[0].x + currentDirection.delta.$1) % Constants.gridSize,
      (newSnake[0].y + currentDirection.delta.$2) % Constants.gridSize,
    );

    // Fix for negative modulo in Dart
    final fixedHead = Point(
      head.x < 0 ? Constants.gridSize + head.x : head.x,
      head.y < 0 ? Constants.gridSize + head.y : head.y,
    );

    newSnake.insert(0, fixedHead);

    // Check for self-collision
    if (newSnake.length > 2) {
      for (int i = 1; i < newSnake.length; i++) {
        if (newSnake[i] == fixedHead) {
          _gameOver();
          return;
        }
      }
    }

    // Check if apple is eaten
    if (fixedHead == apple) {
      final newScore = currentScore + 10;
      if (newScore <= Constants.maxScore) {
        currentScore = newScore;
      }
      if (newScore == Constants.maxScore) {
        bestScore = newScore;
        isGameOver = true;
        isGameRunning = false;
        return;
      }
      _generateApple();
    } else {
      newSnake.removeLast();
    }

    snake = newSnake;
  }

  void _generateApple() {
    Random random = Random();
    Point newApple;
    do {
      newApple = Point(
        random.nextInt(Constants.gridSize),
        random.nextInt(Constants.gridSize),
      );
    } while (snake.contains(newApple));
    apple = newApple;
  }

  void _gameOver() {
    isGameOver = true;
    isGameRunning = false;
    if (currentScore > bestScore) {
      bestScore = currentScore;
      _saveBestScore();
    }
  }

  void _saveBestScore() {
    // Handled in main.dart with SharedPreferences
  }

  void restart() {
    startGame();
  }
}