import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLang { darija, arabic, french, german }

extension AppLangX on AppLang {
  bool get isRtl => this == AppLang.darija || this == AppLang.arabic;

  Locale get locale {
    switch (this) {
      case AppLang.darija:
      case AppLang.arabic:
        return const Locale('ar'); // Flutter ما فيهاش الدارجة، كنستعملو 'ar' للـ widgets
      case AppLang.french:
        return const Locale('fr');
      case AppLang.german:
        return const Locale('de');
    }
  }

  String get label {
    switch (this) {
      case AppLang.darija:
        return 'الدارجة المغربية';
      case AppLang.arabic:
        return 'العربية الفصحى';
      case AppLang.french:
        return 'Français';
      case AppLang.german:
        return 'Deutsch';
    }
  }
}

class AppSettings {
  final AppLang lang;
  final ThemeMode themeMode;
  final bool onboardingDone;

  const AppSettings({
    required this.lang,
    required this.themeMode,
    required this.onboardingDone,
  });

  AppSettings copyWith({
    AppLang? lang,
    ThemeMode? themeMode,
    bool? onboardingDone,
  }) =>
      AppSettings(
        lang: lang ?? this.lang,
        themeMode: themeMode ?? this.themeMode,
        onboardingDone: onboardingDone ?? this.onboardingDone,
      );
}

final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override in main()'),
);

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    final p = ref.read(sharedPrefsProvider);
    final lang = AppLang.values.firstWhere(
      (l) => l.name == p.getString('lang'),
      orElse: () => AppLang.darija,
    );
    final theme = ThemeMode.values.firstWhere(
      (t) => t.name == p.getString('theme'),
      orElse: () => ThemeMode.system,
    );
    return AppSettings(
      lang: lang,
      themeMode: theme,
      onboardingDone: p.getBool('onboarding_done') ?? false,
    );
  }

  Future<void> setLang(AppLang l) async {
    await ref.read(sharedPrefsProvider).setString('lang', l.name);
    state = state.copyWith(lang: l);
  }

  Future<void> setTheme(ThemeMode m) async {
    await ref.read(sharedPrefsProvider).setString('theme', m.name);
    state = state.copyWith(themeMode: m);
  }

  Future<void> finishOnboarding() async {
    await ref.read(sharedPrefsProvider).setBool('onboarding_done', true);
    state = state.copyWith(onboardingDone: true);
  }
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
