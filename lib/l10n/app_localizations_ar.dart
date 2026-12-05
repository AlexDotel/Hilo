// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'اليوم';

  @override
  String get navHeatmap => 'الخريطة';

  @override
  String get navHabits => 'العادات';

  @override
  String get newHabitTooltip => 'عادة جديدة';

  @override
  String get lockedTitle => 'تطبيق Hilo مقفل';

  @override
  String get unlockButton => 'فتح القفل';

  @override
  String get biometricReason => 'افتح قفل Hilo للوصول إلى عاداتك';

  @override
  String get biometricUnavailableError =>
      'المصادقة البيومترية غير متوفرة أو تم إلغاؤها على هذا الجهاز.';

  @override
  String todayHeader(String date) {
    return 'اليوم · $date';
  }

  @override
  String get todayLabel => 'اليوم';

  @override
  String get completeLabel => 'مكتمل!';

  @override
  String get todayHabitsSection => 'عاداتك اليوم';

  @override
  String errorLoadingHabits(String error) {
    return 'خطأ في تحميل العادات: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درع',
      many: '$count درعًا',
      few: '$count دروع',
      two: 'درعان',
      one: 'درع واحد',
      zero: '0 درع',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => 'طرح 1';

  @override
  String get addOneTooltip => 'إضافة 1';

  @override
  String get dayOptionsTooltip => 'خيارات اليوم';

  @override
  String get restDaySubtitle => 'يوم راحة · السلسلة محمية';

  @override
  String get freeDaySubtitle => 'يوم حر · اختياري اليوم';

  @override
  String streakShort(int count) {
    return 'سلسلة $countي';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target هذا الأسبوع';
  }

  @override
  String get removeRestDay => 'إزالة يوم الراحة';

  @override
  String get markAsRestDay => 'تحديد كيوم راحة';

  @override
  String get restDayDescription =>
      'يجمّد سلسلتك اليوم دون التأثير على التزامك.';

  @override
  String get privateNoteLabel => 'ملاحظة يومية خاصة (مشفّرة على جهازك)';

  @override
  String get privateNoteHint => 'مثال: تمرين خفيف بعد العمل...';

  @override
  String get saveNote => 'حفظ الملاحظة';

  @override
  String get emptyTodayTitle => 'ابدأ خيطك الأول';

  @override
  String get emptyTodayBody =>
      'أنشئ عادة يومية أو أسبوعية مرنة. كل يوم مكتمل يضيء خريطتك الحرارية.';

  @override
  String get createFirstHabit => 'إنشاء أول عادة';

  @override
  String get heatmapTitle => 'الخريطة الحرارية';

  @override
  String get range16Weeks => '16 أسبوع';

  @override
  String get range1Year => 'سنة';

  @override
  String get filterGlobal => 'الكل';

  @override
  String get globalHeatmapTitle => 'خيطك الشامل';

  @override
  String get tapDayToEdit => 'اضغط على يوم للتعديل';

  @override
  String get metricConsistency => 'الالتزام';

  @override
  String get metricLast30Days => 'آخر 30 يومًا';

  @override
  String get metricCurrentStreak => 'السلسلة الحالية';

  @override
  String get metricBestStreak => 'أفضل سلسلة';

  @override
  String get metricAllTime => 'الرقم القياسي';

  @override
  String daysCompact(int count) {
    return '$countي';
  }

  @override
  String get retroactiveEditHint => 'تعديل بأثر رجعي · اضغط للتحديد أو الإلغاء';

  @override
  String get noActiveHabits => 'لا توجد عادات نشطة.';

  @override
  String get removePause => 'استئناف';

  @override
  String get restAction => 'راحة';

  @override
  String get legendLess => 'أقل';

  @override
  String get legendMore => 'أكثر';

  @override
  String get legendShield => 'درع';

  @override
  String get weekdayMon => 'ن';

  @override
  String get weekdayTue => 'ث';

  @override
  String get weekdayWed => 'ر';

  @override
  String get weekdayThu => 'خ';

  @override
  String get weekdayFri => 'ج';

  @override
  String get weekdaySat => 'س';

  @override
  String get weekdaySun => 'ح';

  @override
  String get habitsTitle => 'العادات';

  @override
  String get securitySettingsTooltip => 'الأمان والإعدادات';

  @override
  String errorGeneric(String error) {
    return 'خطأ: $error';
  }

  @override
  String get noHabitsYet => 'لم تقم بإنشاء أي عادات بعد.';

  @override
  String activeSection(int count) {
    return 'النشطة ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'المؤرشفة ($count)';
  }

  @override
  String get actionEdit => 'تعديل';

  @override
  String get actionRestore => 'استعادة';

  @override
  String get actionArchive => 'أرشفة';

  @override
  String get actionDelete => 'حذف';

  @override
  String get scheduleEveryDay => 'كل يوم';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يومًا في الأسبوع',
      few: '$count أيام في الأسبوع',
      two: 'يومان في الأسبوع',
      one: 'يوم واحد في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة في الأسبوع',
      few: '$count مرات في الأسبوع',
      two: 'مرتان في الأسبوع',
      one: 'مرة واحدة في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · الدروع مفعّلة';

  @override
  String get appearanceAndSecurity => 'المظهر والأمان';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageSection => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get biometricLockTitle => 'القفل البيومتري';

  @override
  String get biometricLockSubtitle => 'اطلب بصمة الإصبع أو الوجه عند فتح Hilo.';

  @override
  String get screenPrivacyTitle => 'حماية الشاشة (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'يخفي المحتوى في التطبيقات الحديثة ويمنع لقطات الشاشة.';

  @override
  String get widgetPrivacyTitle => 'الوضع الخاص في أداة Android';

  @override
  String get widgetPrivacySubtitle => 'يخفي أسماء العادات على الشاشة الرئيسية.';

  @override
  String get exportBackupTitle => 'تصدير نسخة احتياطية مشفّرة (.hilo)';

  @override
  String get exportBackupSubtitle => 'تشفير محلي AES-256-GCM بكلمة مرورك.';

  @override
  String get importBackupTitle => 'استيراد نسخة احتياطية مشفّرة';

  @override
  String get importBackupSubtitle => 'استعد العادات والسجل من نص .hilo.';

  @override
  String get backupPasswordTitle => 'كلمة مرور النسخة الاحتياطية';

  @override
  String get backupPasswordHint => '8 أحرف على الأقل';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionEncrypt => 'تشفير';

  @override
  String get backupCopiedSnack =>
      'تم نسخ النسخة الاحتياطية المشفّرة AES-256 إلى الحافظة.';

  @override
  String get importBackupDialogTitle => 'استيراد نسخة احتياطية .hilo';

  @override
  String get encryptedContentLabel => 'المحتوى المشفّر (.hilo)';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get actionImport => 'استيراد';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count عادة بنجاح.',
      many: 'تم استيراد $count عادة بنجاح.',
      few: 'تم استيراد $count عادات بنجاح.',
      two: 'تم استيراد عادتين بنجاح.',
      one: 'تم استيراد عادة واحدة بنجاح.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'عادة جديدة';

  @override
  String get editHabitTitle => 'تعديل العادة';

  @override
  String get habitNameLabel => 'اسم العادة';

  @override
  String get habitNameHint => 'مثال: قراءة 20 دقيقة، تمرين، تأمل';

  @override
  String get habitTypeBinary => 'نعم / لا';

  @override
  String get habitTypeQuantitative => 'كمية';

  @override
  String get dailyTargetLabel => 'الهدف اليومي';

  @override
  String get unitLabel => 'الوحدة';

  @override
  String get unitHint => 'دقيقة، أكواب، كم';

  @override
  String get defaultUnitValue => 'أكواب';

  @override
  String get flexibleFrequencyLabel => 'تكرار مرن';

  @override
  String get freqDaily => 'يومي';

  @override
  String get freqSpecificDays => 'أيام';

  @override
  String get freqWeekly => 'أسبوعي';

  @override
  String get colorAndIconLabel => 'اللون والأيقونة';

  @override
  String get autoShieldsTitle => 'دروع الحماية التلقائية';

  @override
  String get autoShieldsSubtitle =>
      'اكسب درعًا واحدًا كل 7 أيام مكتملة لحماية سلسلتك.';

  @override
  String get createHabitButton => 'إنشاء العادة';

  @override
  String get saveChangesButton => 'حفظ التغييرات';

  @override
  String get invalidTargetError => 'أدخل رقمًا صالحًا أكبر من 0.';

  @override
  String get emptyHabitNameError => 'لا يمكن أن يكون اسم العادة فارغًا.';

  @override
  String get habitNameTooLongError => 'يجب ألا يتجاوز اسم العادة 60 حرفًا.';
}
