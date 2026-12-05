import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/l10n/supported_locales.dart';
import 'package:hilo/core/theme/hilo_theme.dart';
import 'package:hilo/features/habits/domain/habit.dart';
import 'package:hilo/features/habits/presentation/habit_editor_sheet.dart';
import 'package:hilo/features/habits/presentation/habit_icons.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class HabitsScreen extends ConsumerWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final allHabitsAsync = ref.watch(allHabitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.habitsTitle),
        actions: [
          IconButton(
            tooltip: l10n.securitySettingsTooltip,
            icon: const Icon(Icons.shield_outlined),
            onPressed: () => _showSecuritySettings(context, ref),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: allHabitsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(l10n.errorGeneric('$err'))),
        data: (habits) {
          final active = habits.where((h) => !h.isArchived).toList();
          final archived = habits.where((h) => h.isArchived).toList();

          if (habits.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.noHabitsYet,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.textSecondary),
                ),
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                children: [
                  if (active.isNotEmpty) ...[
                    _SectionTitle(l10n.activeSection(active.length)),
                    const SizedBox(height: 8),
                    ...active.map((h) => _HabitRow(habit: h)),
                  ],
                  if (archived.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _SectionTitle(l10n.archivedSection(archived.length)),
                    const SizedBox(height: 8),
                    ...archived.map((h) => _HabitRow(habit: h)),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showSecuritySettings(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _SecurityAndThemeSheet(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
        color: context.hiloColors.textSecondary,
      ),
    );
  }
}

class _HabitRow extends ConsumerWidget {
  const _HabitRow({required this.habit});

  final Habit habit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final accent = HiloHabitPalette.fromHex(habit.colorHex);
    final controller = ref.read(trackingControllerProvider);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: accent.withValues(alpha: 0.15),
            child: Icon(
              HiloHabitIcons.resolve(habit.iconKey),
              color: accent,
              size: 20,
            ),
          ),
          title: Text(
            habit.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
            ),
          ),
          subtitle: Text(
            _scheduleSummary(habit, l10n),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: colors.textSecondary),
          ),
          trailing: PopupMenuButton<String>(
            onSelected: (action) async {
              switch (action) {
                case 'edit':
                  await showHabitEditorSheet(context, existing: habit);
                case 'archive':
                  await controller.archiveHabit(habit.id, !habit.isArchived);
                case 'delete':
                  await controller.deleteHabit(habit.id);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'edit', child: Text(l10n.actionEdit)),
              PopupMenuItem(
                value: 'archive',
                child: Text(
                  habit.isArchived ? l10n.actionRestore : l10n.actionArchive,
                ),
              ),
              PopupMenuItem(value: 'delete', child: Text(l10n.actionDelete)),
            ],
          ),
          onTap: () => showHabitEditorSheet(context, existing: habit),
        ),
      ),
    );
  }

  String _scheduleSummary(Habit h, AppLocalizations l10n) {
    final freq = switch (h.schedule) {
      DailySchedule() => l10n.scheduleEveryDay,
      SpecificDaysSchedule(:final weekdays) =>
        l10n.scheduleDaysPerWeek(weekdays.length),
      TimesPerWeekSchedule(:final timesPerWeek) =>
        l10n.scheduleTimesPerWeek(timesPerWeek),
    };
    final shield = h.allowShields ? l10n.shieldsActiveSuffix : '';
    return '$freq$shield';
  }
}

class _SecurityAndThemeSheet extends ConsumerStatefulWidget {
  const _SecurityAndThemeSheet();

  @override
  ConsumerState<_SecurityAndThemeSheet> createState() =>
      _SecurityAndThemeSheetState();
}

class _SecurityAndThemeSheetState
    extends ConsumerState<_SecurityAndThemeSheet> {
  bool _biometric = false;
  bool _screenPrivacy = false;
  bool _widgetPrivacy = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final store = ref.read(secureKeyStoreProvider);
    final bio = await store.isBiometricLockEnabled();
    final screen = await store.isScreenPrivacyEnabled();
    final widgetPriv = await store.isWidgetPrivacyModeEnabled();
    if (!mounted) return;
    setState(() {
      _biometric = bio;
      _screenPrivacy = screen;
      _widgetPrivacy = widgetPriv;
      _loaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeProvider);
    final selectedLocale = ref.watch(localeProvider);
    final keyStore = ref.read(secureKeyStoreProvider);
    final biometricGuard = ref.read(biometricGuardProvider);

    final currentLanguageName = selectedLocale == null
        ? l10n.languageSystem
        : HiloLocales.options
            .where((o) =>
                o.locale.languageCode == selectedLocale.languageCode &&
                o.locale.countryCode == selectedLocale.countryCode)
            .map((o) => o.nativeName)
            .firstOrNull ??
            selectedLocale.languageCode;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.appearanceAndSecurity,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text(
                      l10n.themeSystem,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(
                      l10n.themeLight,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(
                      l10n.themeDark,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (v) =>
                    ref.read(themeModeProvider.notifier).setThemeMode(v.first),
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.language_rounded),
                title: Text(l10n.languageSection),
                subtitle: Text(currentLanguageName),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _showLanguagePicker(context),
              ),
              const Divider(height: 16),
              if (!_loaded)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else ...[
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: _biometric,
                  title: Text(l10n.biometricLockTitle),
                  subtitle: Text(l10n.biometricLockSubtitle),
                  onChanged: (v) async {
                    await keyStore.setBiometricLockEnabled(v);
                    if (!mounted) return;
                    setState(() => _biometric = v);
                  },
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: _screenPrivacy,
                  title: Text(l10n.screenPrivacyTitle),
                  subtitle: Text(l10n.screenPrivacySubtitle),
                  onChanged: (v) async {
                    await keyStore.setScreenPrivacyEnabled(v);
                    await biometricGuard.setScreenPrivacy(v);
                    if (!mounted) return;
                    setState(() => _screenPrivacy = v);
                  },
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: _widgetPrivacy,
                  title: Text(l10n.widgetPrivacyTitle),
                  subtitle: Text(l10n.widgetPrivacySubtitle),
                  onChanged: (v) async {
                    await keyStore.setWidgetPrivacyModeEnabled(v);
                    await ref.read(widgetSyncServiceProvider).syncNow();
                    if (!mounted) return;
                    setState(() => _widgetPrivacy = v);
                  },
                ),
              ],
              const Divider(height: 24),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.enhanced_encryption_outlined),
                title: Text(l10n.exportBackupTitle),
                subtitle: Text(l10n.exportBackupSubtitle),
                onTap: () => _exportBackupDialog(context),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.restore_rounded),
                title: Text(l10n.importBackupTitle),
                subtitle: Text(l10n.importBackupSubtitle),
                onTap: () => _importBackupDialog(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showLanguagePicker(BuildContext context) async {
    final selectedLocale = ref.read(localeProvider);
    final selectedTag = HiloLocales.toTag(selectedLocale);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.75,
            ),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              children: [
                Text(
                  l10n.languageSection,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.languageSystem),
                  trailing: selectedTag == null
                      ? Icon(
                          Icons.check_rounded,
                          color: ctx.hiloColors.accentPrimary,
                        )
                      : null,
                  onTap: () async {
                    await ref.read(localeProvider.notifier).setLocale(null);
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
                ...HiloLocales.options.map((option) {
                  final isSelected = selectedTag == option.tag;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(option.nativeName),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_rounded,
                            color: ctx.hiloColors.accentPrimary,
                          )
                        : null,
                    onTap: () async {
                      await ref
                          .read(localeProvider.notifier)
                          .setLocale(option.locale);
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _exportBackupDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final passphrase = await showDialog<String>(
      context: context,
      builder: (_) => const _ExportBackupDialog(),
    );
    if (passphrase == null || !context.mounted) return;

    final result =
        await ref.read(backupServiceProvider).exportEncrypted(passphrase);
    if (!context.mounted) return;
    result.when(
      success: (envelope) async {
        await Clipboard.setData(ClipboardData(text: envelope));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.backupCopiedSnack)),
        );
      },
      failure: (err) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err.message)),
        );
      },
    );
  }

  Future<void> _importBackupDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final payload = await showDialog<({String envelope, String passphrase})>(
      context: context,
      builder: (_) => const _ImportBackupDialog(),
    );
    if (payload == null || !context.mounted) return;

    final res = await ref.read(backupServiceProvider).importEncrypted(
          encryptedEnvelope: payload.envelope,
          passphrase: payload.passphrase,
        );
    if (!context.mounted) return;
    res.when(
      success: (count) async {
        await ref.read(widgetSyncServiceProvider).syncNow();
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.importedHabitsSnack(count))),
        );
      },
      failure: (err) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err.message)),
        );
      },
    );
  }
}

class _ExportBackupDialog extends StatefulWidget {
  const _ExportBackupDialog();

  @override
  State<_ExportBackupDialog> createState() => _ExportBackupDialogState();
}

class _ExportBackupDialogState extends State<_ExportBackupDialog> {
  late final TextEditingController _passController;

  @override
  void initState() {
    super.initState();
    _passController = TextEditingController();
  }

  @override
  void dispose() {
    _passController.clear();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.backupPasswordTitle),
      content: TextField(
        controller: _passController,
        obscureText: true,
        decoration: InputDecoration(
          labelText: l10n.backupPasswordHint,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _passController.text),
          child: Text(l10n.actionEncrypt),
        ),
      ],
    );
  }
}

class _ImportBackupDialog extends StatefulWidget {
  const _ImportBackupDialog();

  @override
  State<_ImportBackupDialog> createState() => _ImportBackupDialogState();
}

class _ImportBackupDialogState extends State<_ImportBackupDialog> {
  late final TextEditingController _dataController;
  late final TextEditingController _passController;

  @override
  void initState() {
    super.initState();
    _dataController = TextEditingController();
    _passController = TextEditingController();
  }

  @override
  void dispose() {
    _dataController.clear();
    _passController.clear();
    _dataController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.importBackupDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _dataController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.encryptedContentLabel,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.passwordLabel,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            (
              envelope: _dataController.text.trim(),
              passphrase: _passController.text,
            ),
          ),
          child: Text(l10n.actionImport),
        ),
      ],
    );
  }
}
