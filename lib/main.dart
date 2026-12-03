import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/router.dart';
import 'app/theme/app_theme.dart';
import 'core/i18n/app_language.dart';
import 'core/i18n/app_strings.dart';
import 'core/i18n/language_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 语言优先级：用户上次选择 > 系统语言 > 英文。
  final prefs = await SharedPreferences.getInstance();
  final saved = prefs.getString(kLanguagePrefsKey);
  final initial = saved != null
      ? AppLanguage.fromCode(saved)
      : AppLanguage.fromLocale(PlatformDispatcher.instance.locale);

  runApp(
    ProviderScope(
      overrides: [initialLanguageProvider.overrideWithValue(initial)],
      child: const ElsewhereApp(),
    ),
  );
}

class ElsewhereApp extends ConsumerWidget {
  const ElsewhereApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);
    return MaterialApp.router(
      title: 'ELSEWHERE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      locale: language.locale,
      supportedLocales: AppLanguage.values.map((l) => l.locale).toList(),
      localizationsDelegates: const [
        AppStrings.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
    );
  }
}
