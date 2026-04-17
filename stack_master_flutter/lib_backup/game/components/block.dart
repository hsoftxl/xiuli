import 'dart:ui';
import 'package:flame/components.dart';

class Block extends PositionComponent {
  final double width;
  final double height;
  final Color color;
  
  Block({
    required this.width,
    required this.height,
    required this.color,
    required Vector2 position,
  }) : super(position: position, size: Vector2(width, height));

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    final paint = Paint()..color = color;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width, height),
      paint,
    );
    
    final borderPaint = Paint()
      ..color = color.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width, height),
      borderPaint,
    );
  }
}

class Particle {
  double x;
  double y;
  double vx;
  double vy;
  Color color;
  double size;
  double life;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    this.life = 1.0,
  });
}
