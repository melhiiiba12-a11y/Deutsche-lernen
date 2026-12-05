import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/settings/settings_provider.dart';

class LanguagePicker extends ConsumerWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(settingsProvider).lang;
    return Column(
      children: [
        for (final l in AppLang.values)
          Card(
            child: ListTile(
              title: Text(
                l.label,
                textDirection: l.isRtl ? TextDirection.rtl : TextDirection.ltr,
              ),
              trailing: current == l
                  ? Icon(Icons.check_circle,
                      color: Theme.of(context).colorScheme.primary)
                  : const Icon(Icons.circle_outlined),
              onTap: () => ref.read(settingsProvider.notifier).setLang(l),
            ),
          ),
      ],
    );
  }
}
