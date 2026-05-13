import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/counter_provider.dart';
import '../providers/theme_provider.dart';

// provider багцын жишээ дэлгэц.
// CounterProvider болон ThemeProvider-г Consumer/Provider.of ашиглан UI-д холбосон.
class ProviderScreen extends StatelessWidget {
  const ProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'provider: State Management',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 24),

          // Counter хэсэг
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Text(
                    'Counter (ChangeNotifier)',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  // Consumer нь CounterProvider-ийн өөрчлөлтийг сонсож UI rebuild хийдэг
                  Consumer<CounterProvider>(
                    builder: (context, counter, child) {
                      return Text(
                        '${counter.count}',
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle, size: 40),
                        onPressed: () => context.read<CounterProvider>().decrement(),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: () => context.read<CounterProvider>().increment(),
                        child: const Text('+1 Нэмэх'),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        icon: const Icon(Icons.refresh, size: 40),
                        onPressed: () => context.read<CounterProvider>().reset(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Theme toggle хэсэг
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Text(
                    'Theme Toggle (Dark / Light)',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Consumer<ThemeProvider>(
                    builder: (context, theme, child) {
                      return SwitchListTile(
                        title: const Text('Dark Mode'),
                        value: theme.isDarkMode,
                        onChanged: (_) => theme.toggleTheme(),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Switch дарж бүх аппын theme өөрчлөгдөхыг харна уу.\n'
                    'Энэ нь глобал state-г хэрхэн удирдахыг харуулна.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'provider багцын гол онцлог:\n'
            '• ChangeNotifierProvider → state үүсгэх\n'
            '• Consumer<T> → тухайн төрлийн state сонсох\n'
            '• context.read<T>() → нэг удаагийн уншилт\n'
            '• context.watch<T>() → rebuild-тэй сонсолт',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }
}
