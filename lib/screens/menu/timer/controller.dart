import 'dart:async';
import 'package:flutter/material.dart';

class FloatingTimerController extends ChangeNotifier {
  Timer? _timer;
  int _elapsed = 0;

  int get elapsed => _elapsed;
  bool get isRunning => _timer != null;

  void start() {
    _timer?.cancel();
    _elapsed = 0;
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      _elapsed++;
      notifyListeners();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _elapsed = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
