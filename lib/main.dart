import 'package:emoji_dodge/app/storage/score_storage_service.dart';
import 'package:emoji_dodge/app/theme/app_theme.dart';
import 'package:emoji_dodge/features/home/controllers/home_controller.dart';
import 'package:emoji_dodge/features/home/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(ScoreStorageService(), permanent: true);
  runApp(const EmojiDodgeApp());
}

class EmojiDodgeApp extends StatelessWidget {
  const EmojiDodgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Emoji Dodge',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      initialBinding: BindingsBuilder(() {
        Get.put(HomeController());
      }),
      home: const HomeScreen(),
    );
  }
}
