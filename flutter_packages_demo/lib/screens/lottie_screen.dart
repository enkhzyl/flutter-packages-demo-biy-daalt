import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

// lottie багцын жишээ дэлгэц.
// After Effects JSON анимейшн-г Flutter дотор харуулна.
// Assets болон Network URL хоёулаас ачаалж болно.
class LottieScreen extends StatefulWidget {
  const LottieScreen({super.key});

  @override
  State<LottieScreen> createState() => _LottieScreenState();
}

class _LottieScreenState extends State<LottieScreen> {
  bool _isPlaying = true;
  double _progress = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'lottie: JSON Animation',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Доорх жишээнүүд нь public Lottie animation URL-аас ачаалж байна.\n'
            'Assets/ файлаас ч мөн ачаалж болно.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: 24),

          // 1. Simple Lottie from network
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text('1. Хөгжилтэй анимейшн (200x200)'),
                  Lottie.network(
                    'https://lottie.host/5a6b2308-2d33-4345-9436-8677c0c50b2e/6Q5jRq5j1q.json',
                    height: 200,
                    width: 200,
                    repeat: true,
                    animate: _isPlaying,
                    onLoaded: (composition) {
                      debugPrint('Lottie loaded: ${composition.duration}');
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => setState(() => _isPlaying = !_isPlaying),
                        child: Text(_isPlaying ? 'Pause' : 'Play'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 2. Repeat control
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text('2. Reverse + Repeat жишээ'),
                  Lottie.network(
                    'https://lottie.host/c4484408-1111-2222-3333-444455556666/loading.json',
                    height: 150,
                    width: 150,
                    repeat: true,
                    reverse: true,
                    errorBuilder: (context, error, stackTrace) {
                      // URL алдаатай бол fallback харуулна
                      return const Icon(
                        Icons.animation,
                        size: 100,
                        color: Colors.teal,
                      );
                    },
                  ),
                  const Text(
                    'reverse: true → animation буцаж тоглоно',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Lottie багцын чухал property:\n'
            '• data: JSON string эсвэл asset/network URL\n'
            '• repeat: true/false → давтах эсэх\n'
            '• reverse: true/false → буцаж тоглох\n'
            '• animate: true/false → зогсоох/эхлүүлэх\n'
            '• onLoaded: (composition) → ачаалагдсан дараах callback',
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
