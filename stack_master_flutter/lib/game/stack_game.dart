import 'dart:math' as math;
import 'dart:ui';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'game_state.dart';
import 'components/block.dart';
import 'config/levels.dart';
import 'config/themes.dart';

class StackGame extends FlameGame with TapDetector {
  final GameState gameState;
  static const double blockHeight = 25;
  static const double baseBlockHeight = 30;
  
  double canvasWidth = 0;
  double canvasHeight = 0;
  double baseY = 0;
  
  List<Block> stack = [];
  Block? currentBlock;
  int direction = 1;
  double moveSpeed = 3.5;
  double fallSpeed = 15;
  
  final List<Particle> particles = [];
  final List<Particle> edgeParticles = [];
  final math.Random random = math.Random();

  StackGame(this.gameState);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    initGame();
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    canvasWidth = size.x;
    canvasHeight = size.y;
    baseY = canvasHeight - baseBlockHeight - 50;
  }

  void initGame() {
    gameState.reset();
    stack.clear();
    particles.clear();
    edgeParticles.clear();
    
    final level = Levels.all[gameState.currentLevel - 1];
    moveSpeed = level.speed;
    
    final baseBlock = Block(
      width: level.baseWidth,
      height: baseBlockHeight,
      color: gameState.theme == 'candy' ? const Color(0xFF5352ED) : const Color(0xFF2D3436),
      position: Vector2(
        (canvasWidth - level.baseWidth) / 2,
        baseY,
      ),
    );
    stack.add(baseBlock);
    
    generateNewBlock();
  }

  void generateNewBlock() {
    final lastBlock = stack.last;
    direction = currentBlock == null ? 1 : direction * -1;
    
    currentBlock = Block(
      width: lastBlock.width,
      height: blockHeight,
      color: _getRandomColor(),
      position: Vector2(
        direction == 1 ? -lastBlock.width : canvasWidth,
        60,
      ),
    );
  }

  Color _getRandomColor() {
    final colors = [
      const Color(0xFFFF6B6B),
      const Color(0xFFFFA502),
      const Color(0xFFFFFA65),
      const Color(0xFF7BED9F),
      const Color(0xFF70A1FF),
      const Color(0xFF5352ED),
      const Color(0xFFA55EEA),
    ];
    return colors[gameState.score % colors.length];
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (gameState.isPaused || gameState.isGameOver) return;
    
    if (currentBlock != null && !gameState.isFalling) {
      _updateMovingBlock(dt);
    } else if (currentBlock != null && gameState.isFalling) {
      _updateFallingBlock(dt);
    }
    
    _updateParticles(dt);
  }

  void _updateMovingBlock(double dt) {
    currentBlock!.position.x += moveSpeed * direction;
    
    if (currentBlock!.position.x + currentBlock!.width > canvasWidth) {
      direction = -1;
    } else if (currentBlock!.position.x < 0) {
      direction = 1;
    }
  }

  void _updateFallingBlock(double dt) {
    currentBlock!.position.y += fallSpeed;
    
    final topBlock = stack.last;
    if (currentBlock!.position.y + blockHeight >= topBlock.position.y) {
      _handleLanding();
    }
  }

  void _handleLanding() {
    final topBlock = stack.last;
    final overlapStart = currentBlock!.position.x > topBlock.position.x 
        ? currentBlock!.position.x 
        : topBlock.position.x;
    final overlapEnd = (currentBlock!.position.x + currentBlock!.width) < (topBlock.position.x + topBlock.width)
        ? (currentBlock!.position.x + currentBlock!.width)
        : (topBlock.position.x + topBlock.width);
    final overlapWidth = overlapEnd - overlapStart;
    
    if (overlapWidth <= 0.5) {
      _triggerReviveOrGameOver();
      return;
    }
    
    final isPerfect = (currentBlock!.position.x - topBlock.position.x).abs() < 2 &&
        ((currentBlock!.position.x + currentBlock!.width) - (topBlock.position.x + topBlock.width)).abs() < 2;
    
    if (isPerfect) {
      gameState.perfectCount++;
      if (gameState.perfectCount % 3 == 0) {
        gameState.addShield();
      }
      gameState.addShield();
      _createPerfectParticles();
    } else {
      gameState.perfectCount = 0;
    }
    
    final newBlock = Block(
      width: overlapWidth,
      height: blockHeight,
      color: currentBlock!.color,
      position: Vector2(overlapStart, topBlock.position.y - blockHeight),
    );
    stack.add(newBlock);
    gameState.score++;
    gameState.updateScore(gameState.score);
    
    _checkLevelComplete();
    gameState.isFalling = false;
    generateNewBlock();
  }

  void _createPerfectParticles() {
    for (int i = 0; i < 20; i++) {
      particles.add(Particle(
        x: currentBlock!.position.x + currentBlock!.width / 2,
        y: currentBlock!.position.y,
        vx: (random.nextDouble() - 0.5) * 8,
        vy: -random.nextDouble() * 6 - 2,
        color: _getRandomColor(),
        size: random.nextDouble() * 4 + 2,
      ));
    }
  }

  void _triggerReviveOrGameOver() {
    if (gameState.useShield()) {
      final lastBlock = stack.last;
      currentBlock = Block(
        width: lastBlock.width,
        height: blockHeight,
        color: _getRandomColor(),
        position: Vector2(lastBlock.position.x, 60),
      );
      gameState.isFalling = false;
      generateNewBlock();
      return;
    }
    
    gameState.isGameOver = true;
  }

  void _checkLevelComplete() {
    final level = Levels.all[gameState.currentLevel - 1];
    if (gameState.score >= level.target) {
      gameState.isPaused = true;
    }
  }

  void _updateParticles(double dt) {
    particles.removeWhere((p) {
      p.x += p.vx;
      p.y += p.vy;
      p.vy += 0.3;
      p.life -= 0.02;
      return p.life <= 0;
    });
    
    if (particles.length > 500) {
      particles.removeRange(0, particles.length - 300);
    }
    
    edgeParticles.removeWhere((p) {
      p.x += p.vx;
      p.y += p.vy;
      p.vy += (random.nextDouble() - 0.5) * 0.5;
      p.life -= 0.015;
      return p.life <= 0;
    });
    
    if (edgeParticles.length > 200) {
      edgeParticles.removeRange(0, edgeParticles.length - 100);
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    _drawBackground(canvas);
    _drawBlocks(canvas);
    if (currentBlock != null) {
      currentBlock!.render(canvas);
    }
    _drawParticles(canvas);
  }

  void _drawBackground(Canvas canvas) {
    final theme = Themes.getTheme(gameState.theme);
    final gradient = LinearGradient(
      colors: theme.backgroundGradient,
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    final rect = Rect.fromLTWH(0, 0, canvasWidth, canvasHeight);
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
  }

  void _drawBlocks(Canvas canvas) {
    for (final block in stack) {
      block.render(canvas);
    }
  }

  void _drawParticles(Canvas canvas) {
    for (final particle in particles) {
      final paint = Paint()..color = particle.color.withOpacity(particle.life);
      canvas.drawCircle(Offset(particle.x, particle.y), particle.size, paint);
    }
    
    for (final particle in edgeParticles) {
      final paint = Paint()..color = particle.color.withOpacity(particle.life);
      canvas.drawCircle(Offset(particle.x, particle.y), particle.size, paint);
    }
  }

  @override
  void onTapDown(TapDownInfo info) {
    super.onTapDown(info);
    
    if (gameState.isPaused || gameState.isGameOver) return;
    
    if (currentBlock != null && !gameState.isFalling) {
      gameState.isFalling = true;
    }
  }
}
