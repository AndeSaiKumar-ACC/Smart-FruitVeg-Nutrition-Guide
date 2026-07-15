import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_fruitveg_nutrition_guide/providers/theme_provider.dart';
import 'package:smart_fruitveg_nutrition_guide/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const SmartFruitVegApp(),
    ),
  );
}

class SmartFruitVegApp extends StatelessWidget {
  const SmartFruitVegApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          title: 'Smart FruitVeg Nutrition Guide',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true, brightness: Brightness.light),
          darkTheme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true, brightness: Brightness.dark),
          themeMode: themeProvider.themeMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
