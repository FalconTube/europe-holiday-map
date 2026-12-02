import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter/material.dart';

final brightnessProvider =
    NotifierProvider<BrightnessProvider, Brightness>(BrightnessProvider.new);

// State
class BrightnessProvider extends Notifier<Brightness> {
  @override
  Brightness build() => Brightness.light;

  Future<void> switchBrightness() async {
    if (state == Brightness.light) {
      state = Brightness.dark;
    } else {
      state = Brightness.light;
    }
  }
}
