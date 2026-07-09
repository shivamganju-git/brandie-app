import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'presentation/screens/main_feed_screen.dart';

void main() {
  runApp(const QuickShareApp());
}

class QuickShareApp extends StatelessWidget {
  const QuickShareApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quick Share',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const MainFeedScreen(),
    );
  }
}
