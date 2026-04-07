import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/create/create_card_screen.dart';
import 'features/cards/cards_list_screen.dart';
import 'models/card_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化 Hive
  await Hive.initFlutter();
  Hive.registerAdapter(FeiManCardAdapter());

  // 打开存储盒 - 忽略锁错误
  try {
    await Hive.openBox<FeiManCard>(AppConstants.cardsBoxName);
  } catch (e) {
    // 如果锁失败，尝试先删除锁文件
    await Hive.deleteBoxFromDisk(AppConstants.cardsBoxName);
    await Hive.openBox<FeiManCard>(AppConstants.cardsBoxName);
  }

  try {
    await Hive.openBox(AppConstants.settingsBoxName);
  } catch (e) {
    await Hive.deleteBoxFromDisk(AppConstants.settingsBoxName);
    await Hive.openBox(AppConstants.settingsBoxName);
  }

  runApp(
    const ProviderScope(
      child: FeiManCardsApp(),
    ),
  );
}

class FeiManCardsApp extends ConsumerWidget {
  const FeiManCardsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Router 配置
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppConstants.routeHome,
    routes: [
      GoRoute(
        path: AppConstants.routeHome,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'cards',
            name: 'cards',
            builder: (context, state) => const CardsListScreen(),
          ),
          GoRoute(
            path: 'create',
            name: 'create',
            builder: (context, state) => const CreateCardScreen(),
          ),
        ],
      ),
    ],
  );
});
