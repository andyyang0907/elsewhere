import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/ai_settings.dart';

class AiSettingsNotifier extends AsyncNotifier<AiSettings> {
  @override
  Future<AiSettings> build() => AiSettings.load();

  Future<void> save(AiSettings next) async {
    await next.save();
    state = AsyncData(next);
  }
}

final aiSettingsProvider =
    AsyncNotifierProvider<AiSettingsNotifier, AiSettings>(AiSettingsNotifier.new);
