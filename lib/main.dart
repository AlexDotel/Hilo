import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/database/hilo_database.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/l10n/supported_locales.dart';
import 'package:hilo/core/router/hilo_shell.dart';
import 'package:hilo/core/security/biometric_guard.dart';
import 'package:hilo/core/security/secure_key_store.dart';
import 'package:hilo/core/theme/hilo_theme.dart';
import 'package:hilo/features/widget_sync/infrastructure/android_home_widget_adapter.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();

  final keyStore = FlutterSecureKeyStore();
  final dbKey = await keyStore.getOrCreateDatabaseKey();
  final database = HiloDatabase.encrypted(hexKey: dbKey);

  final biometricEnabled = await keyStore.isBiometricLockEnabled();
  final screenPrivacyEnabled = await keyStore.isScreenPrivacyEnabled();
  final preferredLocaleTag = await keyStore.getPreferredLocaleTag();
  if (screenPrivacyEnabled) {
    await BiometricGuard().setScreenPrivacy(true);
  }

  await HomeWidget.registerInteractivityCallback(hiloWidgetBackgroundCallback);

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        secureKeyStoreProvider.overrideWithValue(keyStore),
        initialLocaleTagProvider.overrideWithValue(preferredLocaleTag),
      ],
      child: HiloApp(requireBiometricOnStart: biometricEnabled),
    ),
  );
}

class HiloApp extends ConsumerWidget {
  const HiloApp({
    super.key,
    this.requireBiometricOnStart = false,
  });

  final bool requireBiometricOnStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      restorationScopeId: 'hilo_app',
      onGenerateTitle: (context) => AppLocalizations.of(context)?.appTitle ?? 'Hilo',
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: HiloLocales.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      themeMode: themeMode,
      theme: HiloTheme.light(),
      darkTheme: HiloTheme.dark(),
      home: HiloShell(requireBiometricOnStart: requireBiometricOnStart),
    );
  }
}
