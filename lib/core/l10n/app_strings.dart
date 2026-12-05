import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings/settings_provider.dart';

typedef _T = Map<AppLang, String>;

const Map<String, _T> appStringsData = {
  'appName': {
    AppLang.darija: 'تعلم الألمانية',
    AppLang.arabic: 'تعلّم الألمانية',
    AppLang.french: 'Apprendre l’allemand',
    AppLang.german: 'Deutsch lernen',
  },
  'chooseLang': {
    AppLang.darija: 'اختار لغة التطبيق',
    AppLang.arabic: 'اختر لغة التطبيق',
    AppLang.french: 'Choisissez la langue de l’application',
    AppLang.german: 'Wähle die Sprache der App',
  },
  'onb2Title': {
    AppLang.darija: 'من A1 حتى B1',
    AppLang.arabic: 'من A1 إلى B1',
    AppLang.french: 'De A1 à B1',
    AppLang.german: 'Von A1 bis B1',
  },
  'onb2Body': {
    AppLang.darija: 'دروس منظمة، مفردات، قصص وتمارين بالتدريج.',
    AppLang.arabic: 'دروس منظمة ومفردات وقصص وتمارين بشكل تدريجي.',
    AppLang.french: 'Leçons structurées, vocabulaire, histoires et exercices progressifs.',
    AppLang.german: 'Strukturierte Lektionen, Wortschatz, Geschichten und Übungen.',
  },
  'onb3Title': {
    AppLang.darija: 'تعلم بلا أنترنت',
    AppLang.arabic: 'تعلّم بدون إنترنت',
    AppLang.french: 'Apprenez hors ligne',
    AppLang.german: 'Lernen ohne Internet',
  },
  'onb3Body': {
    AppLang.darija: 'الدروس والتمارين كتخدم بلا أنترنت، وتقدمك كيتسجل فالتليفون.',
    AppLang.arabic: 'الدروس والتمارين تعمل دون إنترنت، ويُحفظ تقدمك على جهازك.',
    AppLang.french: 'Les leçons et exercices fonctionnent hors ligne et votre progression est enregistrée.',
    AppLang.german: 'Lektionen und Übungen funktionieren offline, dein Fortschritt wird gespeichert.',
  },
  'next': {
    AppLang.darija: 'التالي',
    AppLang.arabic: 'التالي',
    AppLang.french: 'Suivant',
    AppLang.german: 'Weiter',
  },
  'start': {
    AppLang.darija: 'بدا',
    AppLang.arabic: 'ابدأ',
    AppLang.french: 'Commencer',
    AppLang.german: 'Starten',
  },
  'home': {
    AppLang.darija: 'الرئيسية',
    AppLang.arabic: 'الرئيسية',
    AppLang.french: 'Accueil',
    AppLang.german: 'Startseite',
  },
  'homeSoon': {
    AppLang.darija: 'لوحة التحكم غادي تجي فالمرحلة 2.',
    AppLang.arabic: 'لوحة التحكم ستأتي في المرحلة 2.',
    AppLang.french: 'Le tableau de bord arrive à la phase 2.',
    AppLang.german: 'Das Dashboard kommt in Phase 2.',
  },
  'settings': {
    AppLang.darija: 'الإعدادات',
    AppLang.arabic: 'الإعدادات',
    AppLang.french: 'Paramètres',
    AppLang.german: 'Einstellungen',
  },
  'language': {
    AppLang.darija: 'اللغة',
    AppLang.arabic: 'اللغة',
    AppLang.french: 'Langue',
    AppLang.german: 'Sprache',
  },
  'theme': {
    AppLang.darija: 'المظهر',
    AppLang.arabic: 'المظهر',
    AppLang.french: 'Thème',
    AppLang.german: 'Design',
  },
  'themeSystem': {
    AppLang.darija: 'تلقائي',
    AppLang.arabic: 'تلقائي',
    AppLang.french: 'Auto',
    AppLang.german: 'Automatisch',
  },
  'themeLight': {
    AppLang.darija: 'فاتح',
    AppLang.arabic: 'فاتح',
    AppLang.french: 'Clair',
    AppLang.german: 'Hell',
  },
  'themeDark': {
    AppLang.darija: 'غامق',
    AppLang.arabic: 'داكن',
    AppLang.french: 'Sombre',
    AppLang.german: 'Dunkel',
  },
};

class S {
  final AppLang lang;
  const S(this.lang);

  String t(String key) => appStringsData[key]?[lang] ?? key;
}

final stringsProvider = Provider<S>((ref) {
  return S(ref.watch(settingsProvider).lang);
});
