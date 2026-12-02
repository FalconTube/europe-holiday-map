import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter/material.dart';

final selectedDatesProvider =
    NotifierProvider<SelectedDatesProvider, DateTimeRange?>(
        SelectedDatesProvider.new);

// State
class SelectedDatesProvider extends Notifier<DateTimeRange?> {
  @override
  DateTimeRange? build() => null;

  Future<void> update(DateTimeRange dates) async {
    state = dates;
  }
}
