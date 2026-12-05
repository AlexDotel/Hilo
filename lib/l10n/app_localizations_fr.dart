// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navHeatmap => 'Carte';

  @override
  String get navHabits => 'Habitudes';

  @override
  String get newHabitTooltip => 'Nouvelle habitude';

  @override
  String get lockedTitle => 'Hilo est verrouillé';

  @override
  String get unlockButton => 'Déverrouiller';

  @override
  String get biometricReason =>
      'Déverrouillez Hilo pour accéder à vos habitudes';

  @override
  String get biometricUnavailableError =>
      'L\'authentification biométrique est indisponible ou a été révoquée sur cet appareil.';

  @override
  String todayHeader(String date) {
    return 'Aujourd\'hui · $date';
  }

  @override
  String get todayLabel => 'Aujourd\'hui';

  @override
  String get completeLabel => 'Terminé !';

  @override
  String get todayHabitsSection => 'VOS HABITUDES DU JOUR';

  @override
  String errorLoadingHabits(String error) {
    return 'Erreur lors du chargement des habitudes : $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boucliers',
      one: '1 bouclier',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => 'Retirer 1';

  @override
  String get addOneTooltip => 'Ajouter 1';

  @override
  String get dayOptionsTooltip => 'Options du jour';

  @override
  String get restDaySubtitle => 'Jour de repos · Série protégée';

  @override
  String get freeDaySubtitle => 'Jour libre · Facultatif aujourd\'hui';

  @override
  String streakShort(int count) {
    return 'Série ${count}j';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target cette semaine';
  }

  @override
  String get removeRestDay => 'Retirer le jour de repos';

  @override
  String get markAsRestDay => 'Marquer comme jour de repos';

  @override
  String get restDayDescription =>
      'Gèle votre série aujourd\'hui sans nuire à votre régularité.';

  @override
  String get privateNoteLabel =>
      'Note privée du jour (chiffrée sur votre appareil)';

  @override
  String get privateNoteHint => 'Ex. Séance légère après le travail...';

  @override
  String get saveNote => 'Enregistrer la note';

  @override
  String get emptyTodayTitle => 'Commencez votre premier fil';

  @override
  String get emptyTodayBody =>
      'Créez une habitude quotidienne ou hebdomadaire flexible. Chaque jour accompli illumine votre carte de chaleur.';

  @override
  String get createFirstHabit => 'Créer ma première habitude';

  @override
  String get heatmapTitle => 'Carte de chaleur';

  @override
  String get range16Weeks => '16 sem.';

  @override
  String get range1Year => '1 an';

  @override
  String get filterGlobal => 'Global';

  @override
  String get globalHeatmapTitle => 'Votre fil global';

  @override
  String get tapDayToEdit => 'Touchez un jour pour modifier';

  @override
  String get metricConsistency => 'Régularité';

  @override
  String get metricLast30Days => '30 derniers jours';

  @override
  String get metricCurrentStreak => 'Série actuelle';

  @override
  String get metricBestStreak => 'Meilleure série';

  @override
  String get metricAllTime => 'Record';

  @override
  String daysCompact(int count) {
    return '${count}j';
  }

  @override
  String get retroactiveEditHint =>
      'Modification rétroactive · Touchez pour cocher ou décocher';

  @override
  String get noActiveHabits => 'Aucune habitude active.';

  @override
  String get removePause => 'Reprendre';

  @override
  String get restAction => 'Repos';

  @override
  String get legendLess => 'Moins';

  @override
  String get legendMore => 'Plus';

  @override
  String get legendShield => 'Bouclier';

  @override
  String get weekdayMon => 'L';

  @override
  String get weekdayTue => 'M';

  @override
  String get weekdayWed => 'M';

  @override
  String get weekdayThu => 'J';

  @override
  String get weekdayFri => 'V';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'D';

  @override
  String get habitsTitle => 'Habitudes';

  @override
  String get securitySettingsTooltip => 'Sécurité et paramètres';

  @override
  String errorGeneric(String error) {
    return 'Erreur : $error';
  }

  @override
  String get noHabitsYet => 'Vous n\'avez encore créé aucune habitude.';

  @override
  String activeSection(int count) {
    return 'ACTIVES ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARCHIVÉES ($count)';
  }

  @override
  String get actionEdit => 'Modifier';

  @override
  String get actionRestore => 'Restaurer';

  @override
  String get actionArchive => 'Archiver';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get scheduleEveryDay => 'Tous les jours';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours par semaine',
      one: '1 jour par semaine',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois par semaine',
      one: '1 fois par semaine',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Boucliers actifs';

  @override
  String get appearanceAndSecurity => 'Apparence et sécurité';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageSection => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get biometricLockTitle => 'Verrouillage biométrique';

  @override
  String get biometricLockSubtitle =>
      'Demande l\'empreinte digitale ou le visage à l\'ouverture de Hilo.';

  @override
  String get screenPrivacyTitle => 'Protection d\'écran (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Masque le contenu dans les apps récentes et bloque les captures.';

  @override
  String get widgetPrivacyTitle => 'Mode privé sur le widget Android';

  @override
  String get widgetPrivacySubtitle =>
      'Masque les noms des habitudes sur l\'écran d\'accueil.';

  @override
  String get exportBackupTitle => 'Exporter une sauvegarde chiffrée (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Chiffrement local AES-256-GCM avec votre mot de passe.';

  @override
  String get importBackupTitle => 'Importer une sauvegarde chiffrée';

  @override
  String get importBackupSubtitle =>
      'Restaure les habitudes et l\'historique depuis un texte .hilo.';

  @override
  String get backupPasswordTitle => 'Mot de passe de sauvegarde';

  @override
  String get backupPasswordHint => '8 caractères minimum';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionEncrypt => 'Chiffrer';

  @override
  String get backupCopiedSnack =>
      'Sauvegarde chiffrée AES-256 copiée dans le presse-papiers.';

  @override
  String get importBackupDialogTitle => 'Importer une sauvegarde .hilo';

  @override
  String get encryptedContentLabel => 'Contenu chiffré (.hilo)';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get actionImport => 'Importer';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habitudes importées avec succès.',
      one: '1 habitude importée avec succès.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'Nouvelle habitude';

  @override
  String get editHabitTitle => 'Modifier l\'habitude';

  @override
  String get habitNameLabel => 'Nom de l\'habitude';

  @override
  String get habitNameHint => 'Ex. Lire 20 minutes, Sport, Méditer';

  @override
  String get habitTypeBinary => 'Oui / Non';

  @override
  String get habitTypeQuantitative => 'Quantité';

  @override
  String get dailyTargetLabel => 'Objectif quotidien';

  @override
  String get unitLabel => 'Unité';

  @override
  String get unitHint => 'min, verres, km';

  @override
  String get defaultUnitValue => 'verres';

  @override
  String get flexibleFrequencyLabel => 'Fréquence flexible';

  @override
  String get freqDaily => 'Quotidien';

  @override
  String get freqSpecificDays => 'Jours';

  @override
  String get freqWeekly => 'Hebdo';

  @override
  String get colorAndIconLabel => 'Couleur et icône';

  @override
  String get autoShieldsTitle => 'Boucliers de grâce automatiques';

  @override
  String get autoShieldsSubtitle =>
      'Gagnez 1 bouclier tous les 7 jours accomplis pour protéger votre série.';

  @override
  String get createHabitButton => 'Créer l\'habitude';

  @override
  String get saveChangesButton => 'Enregistrer';

  @override
  String get invalidTargetError => 'Saisissez un nombre valide supérieur à 0.';

  @override
  String get emptyHabitNameError =>
      'Le nom de l\'habitude ne peut pas être vide.';

  @override
  String get habitNameTooLongError =>
      'Le nom ne doit pas dépasser 60 caractères.';
}
