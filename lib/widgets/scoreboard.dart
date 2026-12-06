import 'package:flutter/material.dart';

class Scoreboard extends StatelessWidget {
  final int currentScore;
  final int bestScore;

  const Scoreboard({
    super.key,
    required this.currentScore,
    required this.bestScore,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final fontSize = screenSize.width < 600
        ? 18.0
        : screenSize.width < 1400
        ? 20.0
        : 24.0;

    return Column(
      children: [
        Text(
          'Current score: $currentScore',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                blurRadius: 4,
                color: Colors.black.withOpacity(0.3),
                offset: const Offset(2, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Best score: $bestScore',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.9),
            shadows: [
              Shadow(
                blurRadius: 4,
                color: Colors.black.withOpacity(0.3),
                offset: const Offset(2, 2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}