// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Today';

  @override
  String get navHeatmap => 'Heatmap';

  @override
  String get navHabits => 'Habits';

  @override
  String get newHabitTooltip => 'New habit';

  @override
  String get lockedTitle => 'Hilo is locked';

  @override
  String get unlockButton => 'Unlock';

  @override
  String get biometricReason => 'Unlock Hilo to access your habits';

  @override
  String get biometricUnavailableError =>
      'Biometric authentication is unavailable or was revoked on this device.';

  @override
  String todayHeader(String date) {
    return 'Today · $date';
  }

  @override
  String get todayLabel => 'Today';

  @override
  String get completeLabel => 'Complete!';

  @override
  String get todayHabitsSection => 'YOUR HABITS TODAY';

  @override
  String errorLoadingHabits(String error) {
    return 'Error loading habits: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shields',
      one: '1 shield',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => 'Subtract 1';

  @override
  String get addOneTooltip => 'Add 1';

  @override
  String get dayOptionsTooltip => 'Day options';

  @override
  String get restDaySubtitle => 'Rest day · Streak protected';

  @override
  String get freeDaySubtitle => 'Free day · Optional today';

  @override
  String streakShort(int count) {
    return 'Streak ${count}d';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target this week';
  }

  @override
  String get removeRestDay => 'Remove rest day';

  @override
  String get markAsRestDay => 'Mark as rest day';

  @override
  String get restDayDescription =>
      'Freezes your streak today without hurting your consistency.';

  @override
  String get privateNoteLabel =>
      'Private daily note (encrypted on your device)';

  @override
  String get privateNoteHint => 'e.g. Light workout after work...';

  @override
  String get saveNote => 'Save note';

  @override
  String get emptyTodayTitle => 'Start your first thread';

  @override
  String get emptyTodayBody =>
      'Create a daily or flexible weekly habit. Every completed day lights up your heatmap.';

  @override
  String get createFirstHabit => 'Create my first habit';

  @override
  String get heatmapTitle => 'Heatmap';

  @override
  String get range16Weeks => '16w';

  @override
  String get range1Year => '1 yr';

  @override
  String get filterGlobal => 'Global';

  @override
  String get globalHeatmapTitle => 'Your Global Thread';

  @override
  String get tapDayToEdit => 'Tap a day to edit';

  @override
  String get metricConsistency => 'Consistency';

  @override
  String get metricLast30Days => 'Last 30 days';

  @override
  String get metricCurrentStreak => 'Current streak';

  @override
  String get metricBestStreak => 'Best streak';

  @override
  String get metricAllTime => 'All time';

  @override
  String daysCompact(int count) {
    return '${count}d';
  }

  @override
  String get retroactiveEditHint =>
      'Retroactive edit · Tap to check or uncheck';

  @override
  String get noActiveHabits => 'No active habits.';

  @override
  String get removePause => 'Resume';

  @override
  String get restAction => 'Rest';

  @override
  String get legendLess => 'Less';

  @override
  String get legendMore => 'More';

  @override
  String get legendShield => 'Shield';

  @override
  String get weekdayMon => 'M';

  @override
  String get weekdayTue => 'T';

  @override
  String get weekdayWed => 'W';

  @override
  String get weekdayThu => 'T';

  @override
  String get weekdayFri => 'F';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'S';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get securitySettingsTooltip => 'Security & Settings';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get noHabitsYet => 'You haven\'t created any habits yet.';

  @override
  String activeSection(int count) {
    return 'ACTIVE ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARCHIVED ($count)';
  }

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionRestore => 'Restore';

  @override
  String get actionArchive => 'Archive';

  @override
  String get actionDelete => 'Delete';

  @override
  String get scheduleEveryDay => 'Every day';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days per week',
      one: '1 day per week',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times per week',
      one: '1 time per week',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Shields on';

  @override
  String get appearanceAndSecurity => 'Appearance & Security';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageSection => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get biometricLockTitle => 'Biometric lock';

  @override
  String get biometricLockSubtitle =>
      'Require fingerprint or face to open Hilo.';

  @override
  String get screenPrivacyTitle => 'Screen privacy (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Hides content in recent apps and blocks screenshots.';

  @override
  String get widgetPrivacyTitle => 'Private mode on Android widget';

  @override
  String get widgetPrivacySubtitle => 'Hides habit names on your home screen.';

  @override
  String get exportBackupTitle => 'Export encrypted backup (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Local AES-256-GCM encryption with your passphrase.';

  @override
  String get importBackupTitle => 'Import encrypted backup';

  @override
  String get importBackupSubtitle =>
      'Restore habits and history from .hilo text.';

  @override
  String get backupPasswordTitle => 'Backup passphrase';

  @override
  String get backupPasswordHint => 'At least 8 characters';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionEncrypt => 'Encrypt';

  @override
  String get backupCopiedSnack =>
      'AES-256 encrypted backup copied to clipboard.';

  @override
  String get importBackupDialogTitle => 'Import .hilo backup';

  @override
  String get encryptedContentLabel => 'Encrypted content (.hilo)';

  @override
  String get passwordLabel => 'Passphrase';

  @override
  String get actionImport => 'Import';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count habits successfully.',
      one: 'Imported 1 habit successfully.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'New habit';

  @override
  String get editHabitTitle => 'Edit habit';

  @override
  String get habitNameLabel => 'Habit name';

  @override
  String get habitNameHint => 'e.g. Read 20 minutes, Workout, Meditate';

  @override
  String get habitTypeBinary => 'Yes / No';

  @override
  String get habitTypeQuantitative => 'Quantity';

  @override
  String get dailyTargetLabel => 'Daily target';

  @override
  String get unitLabel => 'Unit';

  @override
  String get unitHint => 'min, cups, km';

  @override
  String get defaultUnitValue => 'cups';

  @override
  String get flexibleFrequencyLabel => 'Flexible frequency';

  @override
  String get freqDaily => 'Daily';

  @override
  String get freqSpecificDays => 'Days';

  @override
  String get freqWeekly => 'Weekly';

  @override
  String get colorAndIconLabel => 'Color & icon';

  @override
  String get autoShieldsTitle => 'Automatic grace shields';

  @override
  String get autoShieldsSubtitle =>
      'Earn 1 shield every 7 completed days to protect your streak.';

  @override
  String get createHabitButton => 'Create habit';

  @override
  String get saveChangesButton => 'Save changes';

  @override
  String get invalidTargetError => 'Enter a valid number greater than 0.';

  @override
  String get emptyHabitNameError => 'Habit name cannot be empty.';

  @override
  String get habitNameTooLongError =>
      'Habit name must be 60 characters or fewer.';
}
