import 'package:emoji_dodge/core/widgets/animated_gradient_background.dart';
import 'package:emoji_dodge/features/game/controllers/game_controller.dart';
import 'package:emoji_dodge/features/game/widgets/falling_emoji_widget.dart';
import 'package:emoji_dodge/features/game/widgets/game_hud.dart';
import 'package:emoji_dodge/features/game/widgets/game_over_overlay.dart';
import 'package:emoji_dodge/features/game/widgets/player_avatar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameScreen extends GetView<GameController> {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            controller.configureArena(
              Size(constraints.maxWidth, constraints.maxHeight),
            );

            return Stack(
              fit: StackFit.expand,
              children: [
                const AnimatedGradientBackground(),
                GetBuilder<GameController>(
                  builder: (game) {
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: (details) {
                        game.onDragUpdate(details.delta.dx);
                      },
                      child: Stack(
                        children: [
                          for (final emoji in game.fallingEmojis)
                            Positioned(
                              key: ValueKey(emoji.id),
                              left: emoji.x,
                              top: emoji.y,
                              child: FallingEmojiWidget(emoji: emoji),
                            ),
                          Positioned(
                            left: game.playerLeft,
                            top: game.playerTop,
                            child: const PlayerAvatar(),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const Positioned(
                  top: 14,
                  left: 14,
                  right: 14,
                  child: GameHud(),
                ),
                const Center(child: GameOverOverlay()),
              ],
            );
          },
        ),
      ),
    );
  }
}
