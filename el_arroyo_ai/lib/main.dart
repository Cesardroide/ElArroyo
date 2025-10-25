import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/database/hive_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await HiveConfig.init();
  
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  AppTheme.setSystemUIOverlay();
  
  runApp(const ElArroyoAIApp());
}

class ElArroyoAIApp extends StatelessWidget {
  const ElArroyoAIApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'El Arroyo AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}