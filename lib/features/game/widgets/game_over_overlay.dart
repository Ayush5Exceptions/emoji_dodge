import 'package:emoji_dodge/core/widgets/glass_panel.dart';
import 'package:emoji_dodge/core/widgets/primary_action_button.dart';
import 'package:emoji_dodge/features/game/controllers/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameOverOverlay extends GetView<GameController> {
  const GameOverOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final visible = controller.isGameOver.value;

      return IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: visible
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: GlassPanel(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Game Over',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.7,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Final Score: ${controller.score.value}',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 18),
                        PrimaryActionButton(
                          label: 'Play Again',
                          icon: Icons.replay_rounded,
                          onPressed: controller.restartGame,
                        ),
                        const SizedBox(height: 10),
                        TextButton(
                          onPressed: controller.backToHome,
                          child: const Text('Back to Home'),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      );
    });
  }
}
