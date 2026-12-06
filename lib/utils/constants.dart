class Constants {
  static const int gridSize = 20;
  static const int maxScore = 300;
  static const double cellSize = 20.0;
  static const double cellSpacing = 1.0;
  static const Duration moveInterval = Duration(milliseconds: 250);
}

enum Direction {
  up,
  down,
  left,
  right,
}

extension DirectionExtension on Direction {
  (int x, int y) get delta {
    switch (this) {
      case Direction.up:
        return (0, -1);
      case Direction.down:
        return (0, 1);
      case Direction.left:
        return (-1, 0);
      case Direction.right:
        return (1, 0);
    }
  }
}