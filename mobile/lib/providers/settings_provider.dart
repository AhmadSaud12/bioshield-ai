import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsNotifier extends StateNotifier<SettingsState> {
  final dynamic _prefs;

  SettingsNotifier(this._prefs) : super(SettingsState(
    languageCode: 'en',
  ));

  Future<void> setLanguage(String languageCode) async {
    state = SettingsState(languageCode: languageCode);
  }

  String get languageCode => state.languageCode;
}

class SettingsState {
  final String languageCode;

  SettingsState({required this.languageCode});
}

final settingsProvider = StateProvider<SettingsState>((ref) {
  return SettingsState(languageCode: 'en');
});
