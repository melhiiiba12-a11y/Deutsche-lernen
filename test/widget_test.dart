import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:deutsch_lernen/core/l10n/app_strings.dart';
import 'package:deutsch_lernen/core/settings/settings_provider.dart';

void main() {
  test('كل النصوص موجودة بالـ 4 لغات وماشي خاوية', () {
    appStringsData.forEach((key, translations) {
      for (final lang in AppLang.values) {
        expect(translations[lang]?.trim().isNotEmpty ?? false, true,
            reason: 'ناقصة: $key / ${lang.name}');
      }
    });
  });

  test('الدارجة والعربية RTL، الفرنسية والألمانية LTR', () {
    expect(AppLang.darija.isRtl, true);
    expect(AppLang.arabic.isRtl, true);
    expect(AppLang.french.isRtl, false);
    expect(AppLang.german.isRtl, false);
  });

  test('الإعدادات كتتسجل وكتتقرا من جديد', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final c = ProviderContainer(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    );
    addTearDown(c.dispose);

    expect(c.read(settingsProvider).lang, AppLang.darija);

    await c.read(settingsProvider.notifier).setLang(AppLang.german);
    await c.read(settingsProvider.notifier).setTheme(ThemeMode.dark);
    await c.read(settingsProvider.notifier).finishOnboarding();

    final c2 = ProviderContainer(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    );
    addTearDown(c2.dispose);
    final s = c2.read(settingsProvider);
    expect(s.lang, AppLang.german);
    expect(s.themeMode, ThemeMode.dark);
    expect(s.onboardingDone, true);
  });
}
