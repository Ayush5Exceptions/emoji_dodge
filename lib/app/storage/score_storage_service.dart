import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ScoreStorageService extends GetxService {
  static const String _highScoreKey = 'high_score';

  final GetStorage _storage = GetStorage();

  int readHighScore() {
    return _storage.read<int>(_highScoreKey) ?? 0;
  }

  Future<void> writeHighScore(int score) {
    return _storage.write(_highScoreKey, score);
  }
}
