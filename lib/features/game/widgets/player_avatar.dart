import 'package:emoji_dodge/features/game/controllers/game_controller.dart';
import 'package:flutter/material.dart';

class PlayerAvatar extends StatelessWidget {
  const PlayerAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: GameController.playerWidth,
      height: GameController.playerHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF84F4FF), Color(0xFF2F88FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x6042BBFF),
            blurRadius: 14,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: const Center(child: Text('😎', style: TextStyle(fontSize: 17))),
    );
  }
}
