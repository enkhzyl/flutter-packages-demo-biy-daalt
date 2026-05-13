import 'package:flutter/foundation.dart';

// provider багцыг ашиглан state management хийх жишээ.
// CounterProvider нь ChangeNotifier-ийг өвлөсөн бөгөөд
// count утга өөрчлөгдөхөд listen хийсэн Widget-үүд rebuild хийдэг.
class CounterProvider extends ChangeNotifier {
  int _count = 0; // Дотоод (private) тоололч утга

  // Гадагш гаргах getter — UI-с унших боломжтой
  int get count => _count;

  // Тоололчийг нэмэх
  void increment() {
    _count++;
    notifyListeners(); // Сонсож буй Widget-үүдэд rebuild зарлах
  }

  // Тоололчийг хасах
  void decrement() {
    _count--;
    notifyListeners();
  }

  // Тоололчийг тэглэх
  void reset() {
    _count = 0;
    notifyListeners();
  }
}
