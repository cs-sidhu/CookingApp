import 'package:flutter/material.dart';

class BrightnessProvider extends ChangeNotifier {
  Brightness _brightness = Brightness.light;

  Brightness get brightness => _brightness;

  void setBrightness(double value) {
    _brightness = value > 0.5 ? Brightness.light : Brightness.dark;
    notifyListeners();
  }
}
