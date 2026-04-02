import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:emoji_dodge/app/storage/score_storage_service.dart';
import 'package:emoji_dodge/features/game/models/falling_emoji_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameController extends GetxController {
  static const double playerWidth = 78;
  static const double playerHeight = 28;
  static const double playerBottomPadding = 28;

  static const Duration _frameDuration = Duration(milliseconds: 16);
  static const Duration _baseSpawnDuration = Duration(milliseconds: 750);
  static const Duration _scoreDuration = Duration(seconds: 2);
  static const Duration _difficultyDuration = Duration(seconds: 15);
  static const Duration _difficultyTickDuration = Duration(seconds: 1);
  static const int _minSpawnMilliseconds = 250;
  static const int _spawnReductionPerLevel = 90;

  final RxInt score = 0.obs;
  final RxInt bestScore = 0.obs;
  final RxInt difficultyLevel = 1.obs;
  final RxBool isGameOver = false.obs;

  final List<FallingEmojiModel> _fallingEmojis = [];
  final List<String> _emojiPool = const [
    '🔥',
    '💣',
    '🌪️',
    '⚡',
    '🧨',
    '😈',
    '👾',
    '☄️',
    '🪨',
    '🌩️',
  ];

  final Random _random = Random();

  Timer? _frameTimer;
  Timer? _spawnTimer;
  Timer? _scoreTimer;
  Timer? _difficultyTimer;

  Size _arenaSize = Size.zero;
  bool _isRunning = false;
  bool _hasInitializedArena = false;
  int _emojiIdCounter = 0;
  int _elapsedGameSeconds = 0;
  Duration _activeSpawnDuration = _baseSpawnDuration;

  double _playerCenterX = 0;
  final ScoreStorageService _scoreStorageService = Get.find();

  UnmodifiableListView<FallingEmojiModel> get fallingEmojis =>
      UnmodifiableListView(_fallingEmojis);

  double get playerLeft => _playerCenterX - (playerWidth / 2);

  double get playerTop =>
      _arenaSize.height - playerHeight - playerBottomPadding;

  void configureArena(Size size) {
    if (size.width <= 0 || size.height <= 0) {
      return;
    }

    final hasSizeChanged = _arenaSize != size;
    _arenaSize = size;

    if (!_hasInitializedArena) {
      _hasInitializedArena = true;
      _resetGameState();
      _startGameLoop();
      update();
      return;
    }

    if (hasSizeChanged) {
      _playerCenterX = _clampPlayer(_playerCenterX);
      for (final emoji in _fallingEmojis) {
        emoji.x = emoji.x.clamp(
          0.0,
          (_arenaSize.width - emoji.size).clamp(0, double.infinity),
        );
      }
      update();
    }
  }

  void onDragUpdate(double deltaX) {
    if (!_isRunning || isGameOver.value) {
      return;
    }

    _playerCenterX = _clampPlayer(_playerCenterX + deltaX);
    update();
  }

  void restartGame() {
    _stopGameLoop();
    _resetGameState();
    _startGameLoop();
    update();
  }

  void backToHome() {
    Get.back<void>();
  }

  @override
  void onClose() {
    _stopGameLoop();
    super.onClose();
  }

  void _resetGameState() {
    score.value = 0;
    difficultyLevel.value = 1;
    isGameOver.value = false;
    _activeSpawnDuration = _baseSpawnDuration;
    _elapsedGameSeconds = 0;
    _fallingEmojis.clear();
    _playerCenterX = _arenaSize.width / 2;
    bestScore.value = _scoreStorageService.readHighScore();
  }

  void _startGameLoop() {
    if (_arenaSize == Size.zero) {
      return;
    }

    _isRunning = true;

    _frameTimer = Timer.periodic(_frameDuration, (_) => _onFrameTick());
    _startSpawnTimer();
    _scoreTimer = Timer.periodic(_scoreDuration, (_) {
      if (_isRunning) {
        score.value += 1;
      }
    });
    _difficultyTimer = Timer.periodic(_difficultyTickDuration, (_) {
      _onDifficultyTick();
    });
  }

  void _stopGameLoop() {
    _frameTimer?.cancel();
    _spawnTimer?.cancel();
    _scoreTimer?.cancel();
    _difficultyTimer?.cancel();

    _frameTimer = null;
    _spawnTimer = null;
    _scoreTimer = null;
    _difficultyTimer = null;
    _isRunning = false;
  }

  void _onFrameTick() {
    if (!_isRunning) {
      return;
    }

    final dt = _frameDuration.inMilliseconds / 1000;

    for (final emoji in _fallingEmojis) {
      emoji.y += emoji.velocityY * dt;
      emoji.x += emoji.velocityX * dt;
      emoji.rotation += emoji.rotationSpeed * dt;

      if (emoji.x < 0) {
        emoji.x = 0;
      }

      final maxX = _arenaSize.width - emoji.size;
      if (emoji.x > maxX) {
        emoji.x = maxX;
      }
    }

    _fallingEmojis.removeWhere(
      (emoji) => emoji.y > (_arenaSize.height + emoji.size),
    );

    if (_hasCollision()) {
      _triggerGameOver();
      return;
    }

    update();
  }

  void _spawnEmoji() {
    if (!_isRunning || _arenaSize == Size.zero) {
      return;
    }

    final speedBoost = (difficultyLevel.value - 1) * 18;
    final size = _random.nextDouble() * 24 + 34;
    final maxX = (_arenaSize.width - size).clamp(0, double.infinity);

    _fallingEmojis.add(
      FallingEmojiModel(
        id: _emojiIdCounter++,
        symbol: _emojiPool[_random.nextInt(_emojiPool.length)],
        x: maxX == 0 ? 0 : _random.nextDouble() * maxX,
        y: -size,
        size: size,
        velocityY: _random.nextDouble() * 110 + 140 + speedBoost,
        velocityX: (_random.nextDouble() - 0.5) * 50,
        rotationSpeed: (_random.nextDouble() - 0.5) * 2,
      ),
    );
  }

  bool _hasCollision() {
    final playerRect = Rect.fromLTWH(
      playerLeft,
      playerTop,
      playerWidth,
      playerHeight,
    );

    for (final emoji in _fallingEmojis) {
      final hitCircle = Rect.fromCircle(
        center: Offset(emoji.x + (emoji.size / 2), emoji.y + (emoji.size / 2)),
        radius: emoji.size * 0.34,
      );

      if (playerRect.overlaps(hitCircle)) {
        return true;
      }
    }

    return false;
  }

  void _triggerGameOver() {
    _stopGameLoop();
    isGameOver.value = true;
    final currentHighScore = _scoreStorageService.readHighScore();

    if (score.value > currentHighScore) {
      bestScore.value = score.value;
      unawaited(_scoreStorageService.writeHighScore(score.value));
    } else {
      bestScore.value = currentHighScore;
    }
    update();
  }

  double _clampPlayer(double x) {
    final min = playerWidth / 2;
    final max = (_arenaSize.width - (playerWidth / 2)).clamp(
      min,
      double.infinity,
    );
    return x.clamp(min, max);
  }

  void _startSpawnTimer() {
    _spawnTimer?.cancel();
    _spawnTimer = Timer.periodic(_activeSpawnDuration, (_) => _spawnEmoji());
  }

  void _increaseDifficulty() {
    if (!_isRunning) {
      return;
    }

    difficultyLevel.value += 1;

    final levelOffset = difficultyLevel.value - 1;
    final nextSpawnMilliseconds = max(
      _minSpawnMilliseconds,
      _baseSpawnDuration.inMilliseconds -
          (levelOffset * _spawnReductionPerLevel),
    );
    final nextSpawnDuration = Duration(milliseconds: nextSpawnMilliseconds);

    if (nextSpawnDuration != _activeSpawnDuration) {
      _activeSpawnDuration = nextSpawnDuration;
      _startSpawnTimer();
    }

    _spawnEmoji();
    if (difficultyLevel.value.isEven) {
      _spawnEmoji();
    }
  }

  void _onDifficultyTick() {
    if (!_isRunning) {
      return;
    }

    _elapsedGameSeconds += 1;
    if (_elapsedGameSeconds % _difficultyDuration.inSeconds == 0) {
      _increaseDifficulty();
    }
  }
}
