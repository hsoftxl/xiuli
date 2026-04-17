import 'package:flutter/material.dart';
import 'package:flame/flame.dart';
import 'package:provider/provider.dart';
import 'game/game_state.dart';
import 'game/ui/main_menu.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.setPortrait();
  await Flame.device.fullScreen();
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '堆叠大师',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Consumer<GameState>(
        builder: (context, gameState, child) {
          return MainMenu(gameState: gameState);
        },
      ),
    );
  }
}
