import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import '../stack_game.dart';
import '../game_state.dart';

class MainMenu extends StatelessWidget {
  final GameState gameState;

  const MainMenu({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0A2E), Color(0xFF16213E), Color(0xFF0F0F23)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '堆叠大师',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(blurRadius: 10, color: Color(0xFFFF6B9D)),
                    Shadow(blurRadius: 20, color: Color(0xFFFF6B9D)),
                    Shadow(blurRadius: 40, color: Color(0xFFFF6B9D)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '🏆 历史最高: ${gameState.highScore} 层',
                style: const TextStyle(fontSize: 18, color: Color(0xFFFFD700)),
              ),
              const SizedBox(height: 40),
              Column(
                children: [
                  _menuButton('▶ 开始游戏', () => _startGame(context)),
                  const SizedBox(height: 15),
                  _menuButton('🎨 主题', () {}),
                  const SizedBox(height: 15),
                  _menuButton('⚙️ 设置', () {}),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'v1.0.0',
                style: TextStyle(fontSize: 12, color: Colors.white54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF6B9D),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        minimumSize: const Size(200, 50),
      ),
      onPressed: onPressed,
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  void _startGame(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameWidget(
          game: StackGame(gameState),
        ),
      ),
    );
  }
}
