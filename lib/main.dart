import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'features/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CineMotionApp());
}

class CineMotionApp extends StatelessWidget {
  const CineMotionApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CINEMOTION AI STUDIO',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: const HomeScreen(),
      );
}
