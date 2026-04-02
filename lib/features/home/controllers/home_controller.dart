import 'package:emoji_dodge/app/storage/score_storage_service.dart';
import 'package:emoji_dodge/features/game/controllers/game_controller.dart';
import 'package:emoji_dodge/features/game/views/game_screen.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ScoreStorageService _scoreStorageService = Get.find();

  final RxInt highScore = 0.obs;

  @override
  void onInit() {
    super.onInit();
    syncHighScore();
  }

  Future<void> openGame() async {
    await Get.to<void>(
      () => const GameScreen(),
      binding: BindingsBuilder(() {
        Get.put(GameController());
      }),
    );
    syncHighScore();
  }

  void syncHighScore() {
    highScore.value = _scoreStorageService.readHighScore();
  }
}
