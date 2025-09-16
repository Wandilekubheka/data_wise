import 'package:data_wise/core/theme/k_app_theme.dart';
import 'package:data_wise/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: KAppTheme.kAppTheme,
      home: const HomeScreen(),
    );
  }
}
