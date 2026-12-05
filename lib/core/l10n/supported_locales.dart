import 'package:flutter/widgets.dart';

/// Metadata for an app-supported locale.
@immutable
final class SupportedLocaleOption {
  const SupportedLocaleOption({
    required this.locale,
    required this.tag,
    required this.nativeName,
  });

  final Locale locale;
  final String tag;
  final String nativeName;
}

/// Canonical registry of all 9 localized languages supported by Hilo.
abstract final class HiloLocales {
  static const List<SupportedLocaleOption> options = [
    SupportedLocaleOption(
      locale: Locale('en'),
      tag: 'en',
      nativeName: 'English',
    ),
    SupportedLocaleOption(
      locale: Locale('es'),
      tag: 'es',
      nativeName: 'Español',
    ),
    SupportedLocaleOption(
      locale: Locale('pt', 'BR'),
      tag: 'pt_BR',
      nativeName: 'Português (Brasil)',
    ),
    SupportedLocaleOption(
      locale: Locale('fr'),
      tag: 'fr',
      nativeName: 'Français',
    ),
    SupportedLocaleOption(
      locale: Locale('de'),
      tag: 'de',
      nativeName: 'Deutsch',
    ),
    SupportedLocaleOption(
      locale: Locale('ja'),
      tag: 'ja',
      nativeName: '日本語',
    ),
    SupportedLocaleOption(
      locale: Locale('ko'),
      tag: 'ko',
      nativeName: '한국어',
    ),
    SupportedLocaleOption(
      locale: Locale('zh', 'TW'),
      tag: 'zh_TW',
      nativeName: '繁體中文',
    ),
    SupportedLocaleOption(
      locale: Locale('ar'),
      tag: 'ar',
      nativeName: 'العربية',
    ),
  ];

  static final List<Locale> supportedLocales =
      options.map((o) => o.locale).toList(growable: false);

  static Locale? parseTag(String? tag) {
    if (tag == null || tag.isEmpty || tag == 'system') return null;
    for (final option in options) {
      if (option.tag == tag) return option.locale;
    }
    return null;
  }

  static String? toTag(Locale? locale) {
    if (locale == null) return null;
    for (final option in options) {
      if (option.locale.languageCode == locale.languageCode &&
          option.locale.countryCode == locale.countryCode) {
        return option.tag;
      }
    }
    return locale.languageCode;
  }

  static String intlLocaleName(Locale locale) {
    final country = locale.countryCode;
    if (country != null && country.isNotEmpty) {
      return '${locale.languageCode}_$country';
    }
    return locale.languageCode;
  }
}
