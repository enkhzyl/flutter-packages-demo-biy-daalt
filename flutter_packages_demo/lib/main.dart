import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/counter_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';

// Энэхүү апп нь pub.dev-ээс татсан 5 багцыг (http, shared_preferences,
// provider, lottie, qr_flutter) жишээ дэлгэцээр ажиллуулж харуулна.
// Тус бүртэй танилцахын тулд доорх BottomNavigationBar-ыг ашиглана.
void main() {
  runApp(
    // Provider багцыг ашиглан state-г глобал түвшинд удирдах
    // ChangeNotifierProvider нь Counter болон ThemeProvider-г Widget tree-д нэвтрүүлдэг
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeProvider-ийн isDarkMode утгыг ашиглан гадаад өнгөний theme солих
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Packages Demo',
          themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF38BDF8),
              brightness: Brightness.light,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF818CF8),
              brightness: Brightness.dark,
            ),
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}
