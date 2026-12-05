import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// Application brand name
  ///
  /// In en, this message translates to:
  /// **'Hilo'**
  String get appTitle;

  /// Bottom navigation label for Today tab
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// Bottom navigation label for Heatmap tab
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get navHeatmap;

  /// Bottom navigation label for Habits tab
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get navHabits;

  /// Tooltip for floating action button to create a new habit
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get newHabitTooltip;

  /// Title shown on the biometric lock screen
  ///
  /// In en, this message translates to:
  /// **'Hilo is locked'**
  String get lockedTitle;

  /// Button to trigger biometric unlock
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockButton;

  /// System prompt reason for biometric authentication
  ///
  /// In en, this message translates to:
  /// **'Unlock Hilo to access your habits'**
  String get biometricReason;

  /// Message shown when biometric auth cannot be completed due to revoked/unavailable hardware
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is unavailable or was revoked on this device.'**
  String get biometricUnavailableError;

  /// AppBar title on Today screen with formatted date
  ///
  /// In en, this message translates to:
  /// **'Today · {date}'**
  String todayHeader(String date);

  /// Label inside daily progress ring when not yet complete
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// Label inside daily progress ring when all habits are done
  ///
  /// In en, this message translates to:
  /// **'Complete!'**
  String get completeLabel;

  /// Section header above today's habits list
  ///
  /// In en, this message translates to:
  /// **'YOUR HABITS TODAY'**
  String get todayHabitsSection;

  /// Error message when loading habits fails
  ///
  /// In en, this message translates to:
  /// **'Error loading habits: {error}'**
  String errorLoadingHabits(String error);

  /// Global streak count in days
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String streakDays(int count);

  /// Available grace shields count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 shield} other{{count} shields}}'**
  String shieldsCount(int count);

  /// Tooltip for decrementing quantitative habit
  ///
  /// In en, this message translates to:
  /// **'Subtract 1'**
  String get subtractOneTooltip;

  /// Tooltip for incrementing quantitative habit
  ///
  /// In en, this message translates to:
  /// **'Add 1'**
  String get addOneTooltip;

  /// Tooltip for quick day options menu
  ///
  /// In en, this message translates to:
  /// **'Day options'**
  String get dayOptionsTooltip;

  /// Habit subtitle when marked as a rest day
  ///
  /// In en, this message translates to:
  /// **'Rest day · Streak protected'**
  String get restDaySubtitle;

  /// Habit subtitle when not scheduled today
  ///
  /// In en, this message translates to:
  /// **'Free day · Optional today'**
  String get freeDaySubtitle;

  /// Short streak indicator on habit card
  ///
  /// In en, this message translates to:
  /// **'Streak {count}d'**
  String streakShort(int count);

  /// Weekly quota progress for times-per-week habits
  ///
  /// In en, this message translates to:
  /// **'{completed}/{target} this week'**
  String weeklyProgress(int completed, int target);

  /// Action to unmark rest day
  ///
  /// In en, this message translates to:
  /// **'Remove rest day'**
  String get removeRestDay;

  /// Action to mark today as a rest day
  ///
  /// In en, this message translates to:
  /// **'Mark as rest day'**
  String get markAsRestDay;

  /// Explanation of rest day feature
  ///
  /// In en, this message translates to:
  /// **'Freezes your streak today without hurting your consistency.'**
  String get restDayDescription;

  /// Label for private note text field
  ///
  /// In en, this message translates to:
  /// **'Private daily note (encrypted on your device)'**
  String get privateNoteLabel;

  /// Hint for private note text field
  ///
  /// In en, this message translates to:
  /// **'e.g. Light workout after work...'**
  String get privateNoteHint;

  /// Button to save daily note
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get saveNote;

  /// Empty state headline on Today screen
  ///
  /// In en, this message translates to:
  /// **'Start your first thread'**
  String get emptyTodayTitle;

  /// Empty state description on Today screen
  ///
  /// In en, this message translates to:
  /// **'Create a daily or flexible weekly habit. Every completed day lights up your heatmap.'**
  String get emptyTodayBody;

  /// CTA button in empty state
  ///
  /// In en, this message translates to:
  /// **'Create my first habit'**
  String get createFirstHabit;

  /// AppBar title on Heatmap screen
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get heatmapTitle;

  /// Short label for 16-week heatmap range
  ///
  /// In en, this message translates to:
  /// **'16w'**
  String get range16Weeks;

  /// Short label for 1-year heatmap range
  ///
  /// In en, this message translates to:
  /// **'1 yr'**
  String get range1Year;

  /// Filter chip for all habits combined
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get filterGlobal;

  /// Card title for global heatmap
  ///
  /// In en, this message translates to:
  /// **'Your Global Thread'**
  String get globalHeatmapTitle;

  /// Hint above heatmap grid
  ///
  /// In en, this message translates to:
  /// **'Tap a day to edit'**
  String get tapDayToEdit;

  /// Metric card title for 30-day consistency
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get metricConsistency;

  /// Metric card caption for 30-day consistency
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get metricLast30Days;

  /// Metric card title for current streak
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get metricCurrentStreak;

  /// Metric card title for best streak
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get metricBestStreak;

  /// Metric card caption for best streak
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get metricAllTime;

  /// Compact day count like 12d
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String daysCompact(int count);

  /// Subtitle in day inspector bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Retroactive edit · Tap to check or uncheck'**
  String get retroactiveEditHint;

  /// Shown in day inspector when there are no active habits
  ///
  /// In en, this message translates to:
  /// **'No active habits.'**
  String get noActiveHabits;

  /// Button to remove rest day in day inspector
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get removePause;

  /// Button to mark rest day in day inspector
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restAction;

  /// Heatmap intensity legend low end
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get legendLess;

  /// Heatmap intensity legend high end
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get legendMore;

  /// Heatmap legend label for shield indicator
  ///
  /// In en, this message translates to:
  /// **'Shield'**
  String get legendShield;

  /// Single-letter Monday
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get weekdayMon;

  /// Single-letter Tuesday
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayTue;

  /// Single-letter Wednesday
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weekdayWed;

  /// Single-letter Thursday
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayThu;

  /// Single-letter Friday
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get weekdayFri;

  /// Single-letter Saturday
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdaySat;

  /// Single-letter Sunday
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdaySun;

  /// AppBar title on Habits screen
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habitsTitle;

  /// Tooltip for settings icon button
  ///
  /// In en, this message translates to:
  /// **'Security & Settings'**
  String get securitySettingsTooltip;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorGeneric(String error);

  /// Empty state on Habits screen
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any habits yet.'**
  String get noHabitsYet;

  /// Active habits section title
  ///
  /// In en, this message translates to:
  /// **'ACTIVE ({count})'**
  String activeSection(int count);

  /// Archived habits section title
  ///
  /// In en, this message translates to:
  /// **'ARCHIVED ({count})'**
  String archivedSection(int count);

  /// Popup menu edit action
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// Popup menu restore archived habit action
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get actionRestore;

  /// Popup menu archive habit action
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get actionArchive;

  /// Popup menu delete habit action
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// Summary for daily schedule
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get scheduleEveryDay;

  /// Summary for specific days schedule
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day per week} other{{count} days per week}}'**
  String scheduleDaysPerWeek(int count);

  /// Summary for times per week schedule
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time per week} other{{count} times per week}}'**
  String scheduleTimesPerWeek(int count);

  /// Suffix when grace shields are enabled
  ///
  /// In en, this message translates to:
  /// **' · Shields on'**
  String get shieldsActiveSuffix;

  /// Settings bottom sheet title
  ///
  /// In en, this message translates to:
  /// **'Appearance & Security'**
  String get appearanceAndSecurity;

  /// System theme option
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Language selector label in settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// Follow device language option
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// Biometric lock setting title
  ///
  /// In en, this message translates to:
  /// **'Biometric lock'**
  String get biometricLockTitle;

  /// Biometric lock setting description
  ///
  /// In en, this message translates to:
  /// **'Require fingerprint or face to open Hilo.'**
  String get biometricLockSubtitle;

  /// Screen privacy setting title
  ///
  /// In en, this message translates to:
  /// **'Screen privacy (FLAG_SECURE)'**
  String get screenPrivacyTitle;

  /// Screen privacy setting description
  ///
  /// In en, this message translates to:
  /// **'Hides content in recent apps and blocks screenshots.'**
  String get screenPrivacySubtitle;

  /// Widget privacy setting title
  ///
  /// In en, this message translates to:
  /// **'Private mode on Android widget'**
  String get widgetPrivacyTitle;

  /// Widget privacy setting description
  ///
  /// In en, this message translates to:
  /// **'Hides habit names on your home screen.'**
  String get widgetPrivacySubtitle;

  /// Export backup menu item title
  ///
  /// In en, this message translates to:
  /// **'Export encrypted backup (.hilo)'**
  String get exportBackupTitle;

  /// Export backup menu item subtitle
  ///
  /// In en, this message translates to:
  /// **'Local AES-256-GCM encryption with your passphrase.'**
  String get exportBackupSubtitle;

  /// Import backup menu item title
  ///
  /// In en, this message translates to:
  /// **'Import encrypted backup'**
  String get importBackupTitle;

  /// Import backup menu item subtitle
  ///
  /// In en, this message translates to:
  /// **'Restore habits and history from .hilo text.'**
  String get importBackupSubtitle;

  /// Export backup dialog title
  ///
  /// In en, this message translates to:
  /// **'Backup passphrase'**
  String get backupPasswordTitle;

  /// Export backup passphrase hint
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get backupPasswordHint;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Encrypt button in export dialog
  ///
  /// In en, this message translates to:
  /// **'Encrypt'**
  String get actionEncrypt;

  /// Snackbar after exporting backup
  ///
  /// In en, this message translates to:
  /// **'AES-256 encrypted backup copied to clipboard.'**
  String get backupCopiedSnack;

  /// Import backup dialog title
  ///
  /// In en, this message translates to:
  /// **'Import .hilo backup'**
  String get importBackupDialogTitle;

  /// TextField label for encrypted backup content
  ///
  /// In en, this message translates to:
  /// **'Encrypted content (.hilo)'**
  String get encryptedContentLabel;

  /// TextField label for backup passphrase
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get passwordLabel;

  /// Import button in import dialog
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get actionImport;

  /// Snackbar after importing habits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 habit successfully.} other{Imported {count} habits successfully.}}'**
  String importedHabitsSnack(int count);

  /// Habit editor sheet title when creating
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get newHabitTitle;

  /// Habit editor sheet title when editing
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get editHabitTitle;

  /// TextField label for habit name
  ///
  /// In en, this message translates to:
  /// **'Habit name'**
  String get habitNameLabel;

  /// TextField hint for habit name
  ///
  /// In en, this message translates to:
  /// **'e.g. Read 20 minutes, Workout, Meditate'**
  String get habitNameHint;

  /// Binary habit type option
  ///
  /// In en, this message translates to:
  /// **'Yes / No'**
  String get habitTypeBinary;

  /// Quantitative habit type option
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get habitTypeQuantitative;

  /// TextField label for quantitative target
  ///
  /// In en, this message translates to:
  /// **'Daily target'**
  String get dailyTargetLabel;

  /// TextField label for quantitative unit
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitLabel;

  /// TextField hint for quantitative unit
  ///
  /// In en, this message translates to:
  /// **'min, cups, km'**
  String get unitHint;

  /// Default unit for new quantitative habit
  ///
  /// In en, this message translates to:
  /// **'cups'**
  String get defaultUnitValue;

  /// Frequency section label
  ///
  /// In en, this message translates to:
  /// **'Flexible frequency'**
  String get flexibleFrequencyLabel;

  /// Daily frequency segment
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get freqDaily;

  /// Specific days frequency segment
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get freqSpecificDays;

  /// Times per week frequency segment
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get freqWeekly;

  /// Color and icon section label
  ///
  /// In en, this message translates to:
  /// **'Color & icon'**
  String get colorAndIconLabel;

  /// Grace shields toggle title
  ///
  /// In en, this message translates to:
  /// **'Automatic grace shields'**
  String get autoShieldsTitle;

  /// Grace shields toggle description
  ///
  /// In en, this message translates to:
  /// **'Earn 1 shield every 7 completed days to protect your streak.'**
  String get autoShieldsSubtitle;

  /// Submit button when creating habit
  ///
  /// In en, this message translates to:
  /// **'Create habit'**
  String get createHabitButton;

  /// Submit button when editing habit
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChangesButton;

  /// Validation error for invalid numeric target
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number greater than 0.'**
  String get invalidTargetError;

  /// Validation error for empty habit name
  ///
  /// In en, this message translates to:
  /// **'Habit name cannot be empty.'**
  String get emptyHabitNameError;

  /// Validation error for habit name > 60 chars
  ///
  /// In en, this message translates to:
  /// **'Habit name must be 60 characters or fewer.'**
  String get habitNameTooLongError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
