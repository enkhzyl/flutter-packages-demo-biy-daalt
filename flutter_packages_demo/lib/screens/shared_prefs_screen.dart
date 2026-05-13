import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// shared_preferences багцын жишээ дэлгэц.
// Төхөөрөмжийн локал key-value store-д хадгалах/унших/устгах үйлдэл харуулна.
class SharedPrefsScreen extends StatefulWidget {
  const SharedPrefsScreen({super.key});

  @override
  State<SharedPrefsScreen> createState() => _SharedPrefsScreenState();
}

class _SharedPrefsScreenState extends State<SharedPrefsScreen> {
  final TextEditingController _keyController = TextEditingController();
  final TextEditingController _valueController = TextEditingController();
  String _savedData = '';

  // SharedPreferences instance авах (singleton)
  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // Key-value хослол хадгалах
  Future<void> _saveString() async {
    final prefs = await _prefs;
    await prefs.setString(_keyController.text, _valueController.text);
    setState(() {
      _savedData = 'Хадгалагдсан: ${_keyController.text} = ${_valueController.text}';
    });
  }

  // Key-ээр унших
  Future<void> _loadString() async {
    final prefs = await _prefs;
    final value = prefs.getString(_keyController.text);
    setState(() {
      _savedData = value != null
          ? 'Уншсан: ${_keyController.text} = $value'
          : 'Key олдсонгүй';
    });
  }

  // Устгах
  Future<void> _removeKey() async {
    final prefs = await _prefs;
    await prefs.remove(_keyController.text);
    setState(() {
      _savedData = '${_keyController.text} устгагдлаа';
    });
  }

  // Бүх key жагсаах
  Future<void> _listKeys() async {
    final prefs = await _prefs;
    final keys = prefs.getKeys();
    setState(() {
      _savedData = 'Бүх key-үүд:\n${keys.join('\n')}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'shared_preferences: Локал хадгалалт',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _keyController,
            decoration: const InputDecoration(
              labelText: 'Key (жишээ: username)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _valueController,
            decoration: const InputDecoration(
              labelText: 'Value (жишээ: JohnDoe)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                onPressed: _saveString,
                child: const Text('Хадгалах'),
              ),
              ElevatedButton(
                onPressed: _loadString,
                child: const Text('Унших'),
              ),
              ElevatedButton(
                onPressed: _removeKey,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade100,
                ),
                child: const Text('Устгах'),
              ),
              ElevatedButton(
                onPressed: _listKeys,
                child: const Text('Бүх Key жагсаах'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _savedData.isEmpty ? 'Үр дүн энд харагдана...' : _savedData,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Тэмдэглэл:\n• SharedPreferences.getInstance() нь async бөгөөд\n  iOS (NSUserDefaults) / Android (SharedPreferences)\n  платформд түүхийг хүргэдэг.\n• Хадгалах төрөл: String, int, double, bool, List<String>',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }
}
