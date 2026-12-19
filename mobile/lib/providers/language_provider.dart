import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const _storage = FlutterSecureStorage();
const _languageKey = 'selected_language';

class LanguageNotifier extends StateNotifier<String> {
  LanguageNotifier() : super('en') {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final saved = await _storage.read(key: _languageKey);
    if (saved != null) {
      state = saved;
    }
  }

  Future<void> setLanguage(String lang) async {
    state = lang;
    await _storage.write(key: _languageKey, value: lang);
  }
}

final languageProviderNotifier = StateNotifierProvider<LanguageNotifier, String>((ref) {
  return LanguageNotifier();
});
