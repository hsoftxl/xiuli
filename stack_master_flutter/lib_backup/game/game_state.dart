import 'package:flutter/foundation.dart';

class GameState extends ChangeNotifier {
  int score = 0;
  int highScore = 0;
  int currentLevel = 1;
  int highestUnlockedLevel = 1;
  int shields = 0;
  int shieldsUsed = 0;
  int maxShields = 3;
  int perfectCount = 0;
  bool isPaused = false;
  bool isGameOver = false;
  bool isFalling = false;
  String theme = 'candy';
  bool soundEnabled = true;
  bool vibrateEnabled = true;

  void reset() {
    score = 0;
    shields = 0;
    shieldsUsed = 0;
    perfectCount = 0;
    isPaused = false;
    isGameOver = false;
    isFalling = false;
    notifyListeners();
  }

  void addShield() {
    if (shields < maxShields) {
      shields++;
      notifyListeners();
    }
  }

  bool useShield() {
    if (shields > 0) {
      shields--;
      shieldsUsed++;
      notifyListeners();
      return true;
    }
    return false;
  }

  void updateScore(int newScore) {
    score = newScore;
    if (score > highScore) {
      highScore = score;
    }
    notifyListeners();
  }

  void nextLevel() {
    if (currentLevel < 10) {
      currentLevel++;
      if (currentLevel > highestUnlockedLevel) {
        highestUnlockedLevel = currentLevel;
      }
      reset();
      notifyListeners();
    }
  }
}
