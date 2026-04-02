class FallingEmojiModel {
  FallingEmojiModel({
    required this.id,
    required this.symbol,
    required this.x,
    required this.y,
    required this.size,
    required this.velocityY,
    required this.velocityX,
    required this.rotationSpeed,
  });

  final int id;
  final String symbol;
  final double size;
  final double velocityY;
  final double velocityX;
  final double rotationSpeed;
  double x;
  double y;
  double rotation = 0;
}
