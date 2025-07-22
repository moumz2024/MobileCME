import 'dart:async';

import 'package:flutter/material.dart';

class FloatingTimerController extends ChangeNotifier {
  int secondsElapsed = 0;
  Timer? _timer;
  bool isVisible = false;

  void start() {
    if (_timer != null) return;
    secondsElapsed = 0;
    isVisible = true;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      secondsElapsed++;
      notifyListeners();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    isVisible = false;
    notifyListeners();
  }

  String get formattedTime {
    final d = Duration(seconds: secondsElapsed);
    return d.toString().split('.').first;
  }
}
