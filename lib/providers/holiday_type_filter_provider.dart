import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:holiday_map/classes/internal.dart';

final selectedHolidayTypeProvider =
    StateNotifierProvider<SelectedHolidayTypeProvider, SelectedHolidayType>(
        (ref) => SelectedHolidayTypeProvider());

// State
class SelectedHolidayTypeProvider extends StateNotifier<SelectedHolidayType> {
  SelectedHolidayTypeProvider() : super(SelectedHolidayType());

  Future<void> setSchool(bool enable) async {
    final current = state;
    state =
        SelectedHolidayType(useSchool: enable, usePublic: current.usePublic);
  }

  Future<void> setPublic(bool enable) async {
    final current = state;
    state =
        SelectedHolidayType(useSchool: current.useSchool, usePublic: enable);
  }
}
