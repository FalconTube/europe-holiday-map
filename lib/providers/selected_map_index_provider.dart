import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedMapIndexProvider =
    NotifierProvider<SelectedMapNutsProvider, String?>(
        SelectedMapNutsProvider.new);

// State
class SelectedMapNutsProvider extends Notifier<String?> {
  @override
  String? build() => null;

  Future<void> update(String code) async {
    state = code;
  }

  Future<void> reset() async {
    state = null;
  }
}
