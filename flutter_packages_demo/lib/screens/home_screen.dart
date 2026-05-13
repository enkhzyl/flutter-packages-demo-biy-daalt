import 'package:flutter/material.dart';
import 'http_screen.dart';
import 'shared_prefs_screen.dart';
import 'provider_screen.dart';
import 'lottie_screen.dart';
import 'qr_screen.dart';

// Төв дэлгэц — BottomNavigationBar ашиглан 5 таб руу шилжих
// Тус бүр нь өөр багцын жишээ дэлгэц
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // 5 жишээ дэлгэцийн жагсаалт
  final List<Widget> _screens = const [
    HttpScreen(),      // http багц — API дуудлага
    SharedPrefsScreen(), // shared_preferences — локал хадгалалт
    ProviderScreen(),  // provider — state management
    LottieScreen(),    // lottie — анимейшн
    QrScreen(),      // qr_flutter — QR код
  ];

  final List<String> _titles = [
    'HTTP (http)',
    'Local Storage (shared_preferences)',
    'State (provider)',
    'Animation (lottie)',
    'QR Code (qr_flutter)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: 'HTTP',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storage),
            label: 'Storage',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.toggle_on),
            label: 'Provider',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.animation),
            label: 'Lottie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code),
            label: 'QR',
          ),
        ],
      ),
    );
  }
}
