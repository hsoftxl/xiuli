class Level {
  final int level;
  final int target;
  final double baseWidth;
  final double speed;
  final String? special;

  Level({
    required this.level,
    required this.target,
    required this.baseWidth,
    required this.speed,
    this.special,
  });
}

class Levels {
  static final List<Level> all = [
    Level(level: 1, target: 3, baseWidth: 150, speed: 3.5),
    Level(level: 2, target: 5, baseWidth: 140, speed: 3.8),
    Level(level: 3, target: 8, baseWidth: 130, speed: 4.2),
    Level(level: 4, target: 10, baseWidth: 120, speed: 4.5, special: 'reverse'),
    Level(level: 5, target: 12, baseWidth: 110, speed: 4.8, special: 'colorChange'),
    Level(level: 6, target: 15, baseWidth: 100, speed: 5.0, special: 'speedWave'),
    Level(level: 7, target: 18, baseWidth: 90, speed: 5.2, special: 'fakeShake'),
    Level(level: 8, target: 20, baseWidth: 80, speed: 5.5, special: 'baseShake'),
    Level(level: 9, target: 25, baseWidth: 75, speed: 5.8, special: 'waveAndReverse'),
    Level(level: 10, target: 30, baseWidth: 70, speed: 6.0, special: 'all'),
  ];
}
