import 'package:emoji_dodge/features/game/models/falling_emoji_model.dart';
import 'package:flutter/material.dart';

class FallingEmojiWidget extends StatelessWidget {
  const FallingEmojiWidget({super.key, required this.emoji});

  final FallingEmojiModel emoji;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: emoji.rotation,
      child: Container(
        width: emoji.size,
        height: emoji.size,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
        ),
        alignment: Alignment.center,
        child: Text(
          emoji.symbol,
          style: TextStyle(fontSize: emoji.size * 0.62),
        ),
      ),
    );
  }
}
