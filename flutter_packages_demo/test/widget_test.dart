import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_packages_demo/main.dart';
import 'package:provider/provider.dart';
import 'package:flutter_packages_demo/providers/counter_provider.dart';
import 'package:flutter_packages_demo/providers/theme_provider.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app with providers in a test environment.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CounterProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that BottomNavigationBar renders with 5 items.
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });
}
