import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_snake_game/models/game_state.dart';
import 'package:flutter_snake_game/widgets/game_grid.dart';
import 'package:flutter_snake_game/widgets/scoreboard.dart';
import 'package:flutter_snake_game/widgets/controls.dart';
import 'package:flutter_snake_game/widgets/game_over.dart';
import 'package:flutter_snake_game/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const SnakeGameApp());
}

class SnakeGameApp extends StatelessWidget {
  const SnakeGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snake Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const SnakeGame(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SnakeGame extends StatefulWidget {
  const SnakeGame({super.key});

  @override
  State<SnakeGame> createState() => _SnakeGameState();
}

class _SnakeGameState extends State<SnakeGame> {
  GameState? gameState;
  Timer? gameTimer;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadBestScore();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    final bestScore = prefs.getInt('bestScore') ?? 0;
    setState(() {
      gameState = GameState(bestScore: bestScore);
      gameState!.startGame();
      _startGameLoop();
    });
  }

  void _startGameLoop() {
    gameTimer?.cancel();
    gameTimer = Timer.periodic(Constants.moveInterval, (timer) {
      if (gameState != null && gameState!.isGameRunning && !gameState!.isGameOver) {
        setState(() {
          gameState!.moveSnake();
          if (gameState!.isGameOver) {
            timer.cancel();
            _saveBestScore();
          }
        });
      }
    });
  }

  Future<void> _saveBestScore() async {
    if (gameState == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bestScore', gameState!.bestScore);
  }

  void _updateDirection(Direction direction) {
    if (gameState == null || gameState!.isGameOver) return;

    // Prevent reverse movement
    if ((direction == Direction.up && gameState!.lastDirection == Direction.down) ||
        (direction == Direction.down && gameState!.lastDirection == Direction.up) ||
        (direction == Direction.left && gameState!.lastDirection == Direction.right) ||
        (direction == Direction.right && gameState!.lastDirection == Direction.left)) {
      return;
    }

    setState(() {
      gameState!.updateDirection(direction);
    });
  }

  void _restartGame() async {
    final prefs = await SharedPreferences.getInstance();
    final bestScore = prefs.getInt('bestScore') ?? 0;
    setState(() {
      gameState = GameState(bestScore: bestScore);
      gameState!.startGame();
      _startGameLoop();
    });
  }

  void _handleKeyEvent(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        _updateDirection(Direction.up);
      } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        _updateDirection(Direction.down);
      } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        _updateDirection(Direction.left);
      } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        _updateDirection(Direction.right);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (gameState == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: KeyboardListener(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: _handleKeyEvent,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6a93cb), Color(0xFFa4bfef)],
            ),
          ),
          child: SafeArea(
            child: gameState!.isGameOver
                ? Center(
              child: GameOver(
                isWin: gameState!.currentScore == Constants.maxScore,
                onRestart: _restartGame,
              ),
            )
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Scoreboard(
                  currentScore: gameState!.currentScore,
                  bestScore: gameState!.bestScore,
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Center(
                    child: GameGrid(
                      snake: gameState!.snake,
                      apple: gameState!.apple,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Controls(
                    onDirectionChanged: _updateDirection,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
