import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/settings/settings_provider.dart';
import 'language_picker.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final mode = ref.watch(settingsProvider).themeMode;
    return Scaffold(
      appBar: AppBar(title: Text(s.t('settings'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(s.t('language'),
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const LanguagePicker(),
          const SizedBox(height: 24),
          Text(s.t('theme'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                  value: ThemeMode.system, label: Text(s.t('themeSystem'))),
              ButtonSegment(
                  value: ThemeMode.light, label: Text(s.t('themeLight'))),
              ButtonSegment(
                  value: ThemeMode.dark, label: Text(s.t('themeDark'))),
            ],
            selected: {mode},
            onSelectionChanged: (v) =>
                ref.read(settingsProvider.notifier).setTheme(v.first),
          ),
        ],
      ),
    );
  }
}
