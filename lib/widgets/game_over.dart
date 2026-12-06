import 'package:flutter/material.dart';

class GameOver extends StatelessWidget {
  final bool isWin;
  final VoidCallback onRestart;

  const GameOver({
    super.key,
    required this.isWin,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final fontSize = screenSize.width < 600 ? 28.0 : 40.0;
    final buttonFontSize = screenSize.width < 600 ? 16.0 : 20.0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 4,
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isWin ? '🎉 You WIN!' : '💀 Game Over!',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: isWin ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            isWin ? 'Congratulations!' : 'Press the button to restart.',
            style: TextStyle(
              fontSize: fontSize * 0.5,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
            ),
            child: Text(
              'Restart Game',
              style: TextStyle(
                fontSize: buttonFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}