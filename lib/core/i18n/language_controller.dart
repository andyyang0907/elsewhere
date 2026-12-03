import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_language.dart';

/// shared_preferences 中保存界面语言的 key。
const String kLanguagePrefsKey = 'elsewhere.language';

/// 启动时由 main() 覆盖为「已保存的语言」或「系统语言」。
final initialLanguageProvider = Provider<AppLanguage>(
  (ref) => AppLanguage.english,
);

/// 当前界面语言。切换时持久化，重启后保持。
class LanguageNotifier extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => ref.watch(initialLanguageProvider);

  Future<void> setLanguage(AppLanguage language) async {
    if (state == language) return;
    state = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(kLanguagePrefsKey, language.code);
  }
}

final languageProvider =
    NotifierProvider<LanguageNotifier, AppLanguage>(LanguageNotifier.new);
