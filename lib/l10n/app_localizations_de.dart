// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Heute';

  @override
  String get navHeatmap => 'Heatmap';

  @override
  String get navHabits => 'Gewohnheiten';

  @override
  String get newHabitTooltip => 'Neue Gewohnheit';

  @override
  String get lockedTitle => 'Hilo ist gesperrt';

  @override
  String get unlockButton => 'Entsperren';

  @override
  String get biometricReason =>
      'Entsperre Hilo, um auf deine Gewohnheiten zuzugreifen';

  @override
  String get biometricUnavailableError =>
      'Die biometrische Authentifizierung ist auf diesem Gerät nicht verfügbar oder wurde widerrufen.';

  @override
  String todayHeader(String date) {
    return 'Heute · $date';
  }

  @override
  String get todayLabel => 'Heute';

  @override
  String get completeLabel => 'Geschafft!';

  @override
  String get todayHabitsSection => 'DEINE GEWOHNHEITEN HEUTE';

  @override
  String errorLoadingHabits(String error) {
    return 'Fehler beim Laden der Gewohnheiten: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schilde',
      one: '1 Schild',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => '1 abziehen';

  @override
  String get addOneTooltip => '1 hinzufügen';

  @override
  String get dayOptionsTooltip => 'Tagesoptionen';

  @override
  String get restDaySubtitle => 'Ruhetag · Serie geschützt';

  @override
  String get freeDaySubtitle => 'Freier Tag · Heute optional';

  @override
  String streakShort(int count) {
    return 'Serie ${count}T';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target diese Woche';
  }

  @override
  String get removeRestDay => 'Ruhetag entfernen';

  @override
  String get markAsRestDay => 'Als Ruhetag markieren';

  @override
  String get restDayDescription =>
      'Friert deine Serie heute ein, ohne deine Konstanz zu beeinträchtigen.';

  @override
  String get privateNoteLabel =>
      'Private Tagesnotiz (auf deinem Gerät verschlüsselt)';

  @override
  String get privateNoteHint => 'z. B. Leichtes Training nach der Arbeit...';

  @override
  String get saveNote => 'Notiz speichern';

  @override
  String get emptyTodayTitle => 'Starte deinen ersten Faden';

  @override
  String get emptyTodayBody =>
      'Erstelle eine tägliche oder flexible wöchentliche Gewohnheit. Jeder abgeschlossene Tag erhellt deine Heatmap.';

  @override
  String get createFirstHabit => 'Erste Gewohnheit erstellen';

  @override
  String get heatmapTitle => 'Heatmap';

  @override
  String get range16Weeks => '16W';

  @override
  String get range1Year => '1 Jahr';

  @override
  String get filterGlobal => 'Gesamt';

  @override
  String get globalHeatmapTitle => 'Dein Gesamtfaden';

  @override
  String get tapDayToEdit => 'Tag zum Bearbeiten antippen';

  @override
  String get metricConsistency => 'Konstanz';

  @override
  String get metricLast30Days => 'Letzte 30 Tage';

  @override
  String get metricCurrentStreak => 'Aktuelle Serie';

  @override
  String get metricBestStreak => 'Beste Serie';

  @override
  String get metricAllTime => 'Rekord';

  @override
  String daysCompact(int count) {
    return '${count}T';
  }

  @override
  String get retroactiveEditHint =>
      'Nachträgliche Bearbeitung · Tippen zum Abhaken';

  @override
  String get noActiveHabits => 'Keine aktiven Gewohnheiten.';

  @override
  String get removePause => 'Fortsetzen';

  @override
  String get restAction => 'Ruhetag';

  @override
  String get legendLess => 'Weniger';

  @override
  String get legendMore => 'Mehr';

  @override
  String get legendShield => 'Schild';

  @override
  String get weekdayMon => 'M';

  @override
  String get weekdayTue => 'D';

  @override
  String get weekdayWed => 'M';

  @override
  String get weekdayThu => 'D';

  @override
  String get weekdayFri => 'F';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'S';

  @override
  String get habitsTitle => 'Gewohnheiten';

  @override
  String get securitySettingsTooltip => 'Sicherheit & Einstellungen';

  @override
  String errorGeneric(String error) {
    return 'Fehler: $error';
  }

  @override
  String get noHabitsYet => 'Du hast noch keine Gewohnheiten erstellt.';

  @override
  String activeSection(int count) {
    return 'AKTIV ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARCHIVIERT ($count)';
  }

  @override
  String get actionEdit => 'Bearbeiten';

  @override
  String get actionRestore => 'Wiederherstellen';

  @override
  String get actionArchive => 'Archivieren';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get scheduleEveryDay => 'Jeden Tag';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage pro Woche',
      one: '1 Tag pro Woche',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal pro Woche',
      one: '1 Mal pro Woche',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Schilde aktiv';

  @override
  String get appearanceAndSecurity => 'Design & Sicherheit';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageSection => 'Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get biometricLockTitle => 'Biometrische Sperre';

  @override
  String get biometricLockSubtitle =>
      'Fingerabdruck oder Gesicht beim Öffnen von Hilo abfragen.';

  @override
  String get screenPrivacyTitle => 'Bildschirmschutz (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Blendet Inhalte in den letzten Apps aus und blockiert Screenshots.';

  @override
  String get widgetPrivacyTitle => 'Privatmodus im Android-Widget';

  @override
  String get widgetPrivacySubtitle =>
      'Blendet Gewohnheitsnamen auf dem Startbildschirm aus.';

  @override
  String get exportBackupTitle => 'Verschlüsseltes Backup exportieren (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Lokale AES-256-GCM-Verschlüsselung mit deinem Passwort.';

  @override
  String get importBackupTitle => 'Verschlüsseltes Backup importieren';

  @override
  String get importBackupSubtitle =>
      'Gewohnheiten und Verlauf aus .hilo-Text wiederherstellen.';

  @override
  String get backupPasswordTitle => 'Backup-Passwort';

  @override
  String get backupPasswordHint => 'Mindestens 8 Zeichen';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionEncrypt => 'Verschlüsseln';

  @override
  String get backupCopiedSnack =>
      'AES-256-verschlüsseltes Backup in die Zwischenablage kopiert.';

  @override
  String get importBackupDialogTitle => '.hilo-Backup importieren';

  @override
  String get encryptedContentLabel => 'Verschlüsselter Inhalt (.hilo)';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get actionImport => 'Importieren';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gewohnheiten erfolgreich importiert.',
      one: '1 Gewohnheit erfolgreich importiert.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'Neue Gewohnheit';

  @override
  String get editHabitTitle => 'Gewohnheit bearbeiten';

  @override
  String get habitNameLabel => 'Name der Gewohnheit';

  @override
  String get habitNameHint => 'z. B. 20 Min. lesen, Sport, Meditieren';

  @override
  String get habitTypeBinary => 'Ja / Nein';

  @override
  String get habitTypeQuantitative => 'Menge';

  @override
  String get dailyTargetLabel => 'Tagesziel';

  @override
  String get unitLabel => 'Einheit';

  @override
  String get unitHint => 'Min., Gläser, km';

  @override
  String get defaultUnitValue => 'Gläser';

  @override
  String get flexibleFrequencyLabel => 'Flexible Häufigkeit';

  @override
  String get freqDaily => 'Täglich';

  @override
  String get freqSpecificDays => 'Tage';

  @override
  String get freqWeekly => 'Wöchentlich';

  @override
  String get colorAndIconLabel => 'Farbe & Symbol';

  @override
  String get autoShieldsTitle => 'Automatische Schutzschilde';

  @override
  String get autoShieldsSubtitle =>
      'Verdiene alle 7 abgeschlossenen Tage 1 Schild zum Schutz deiner Serie.';

  @override
  String get createHabitButton => 'Gewohnheit erstellen';

  @override
  String get saveChangesButton => 'Änderungen speichern';

  @override
  String get invalidTargetError => 'Gib eine gültige Zahl größer als 0 ein.';

  @override
  String get emptyHabitNameError => 'Der Name darf nicht leer sein.';

  @override
  String get habitNameTooLongError =>
      'Der Name darf höchstens 60 Zeichen lang sein.';
}
