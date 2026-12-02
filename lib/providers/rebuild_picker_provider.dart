import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

final keyProvider = NotifierProvider<KeyProvider, Key>(KeyProvider.new);

// State
class KeyProvider extends Notifier<Key> {
  @override
  Key build() => UniqueKey();

  Future<void> reset() async {
    state = UniqueKey();
  }
}

final controllerProvider =
    NotifierProvider<ControllerProvider, DateRangePickerController>(
        ControllerProvider.new);

// State
class ControllerProvider extends Notifier<DateRangePickerController> {
  @override
  DateRangePickerController build() => DateRangePickerController();

  Future<void> reset() async {
    state = DateRangePickerController();
  }
}
