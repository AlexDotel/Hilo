// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => '今日';

  @override
  String get navHeatmap => '熱力圖';

  @override
  String get navHabits => '習慣';

  @override
  String get newHabitTooltip => '新增習慣';

  @override
  String get lockedTitle => 'Hilo 已鎖定';

  @override
  String get unlockButton => '解鎖';

  @override
  String get biometricReason => '解鎖 Hilo 以存取您的習慣';

  @override
  String get biometricUnavailableError => '此裝置無法使用生物辨識或已撤銷權限。';

  @override
  String todayHeader(String date) {
    return '今日 · $date';
  }

  @override
  String get todayLabel => '今日';

  @override
  String get completeLabel => '全部完成！';

  @override
  String get todayHabitsSection => '今日習慣';

  @override
  String errorLoadingHabits(String error) {
    return '載入習慣時發生錯誤：$error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個護盾',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => '減 1';

  @override
  String get addOneTooltip => '加 1';

  @override
  String get dayOptionsTooltip => '當日選項';

  @override
  String get restDaySubtitle => '休息日 · 連續紀錄受保護';

  @override
  String get freeDaySubtitle => '自由日 · 今日可選';

  @override
  String streakShort(int count) {
    return '連續 $count 天';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '本週 $completed/$target';
  }

  @override
  String get removeRestDay => '取消休息日';

  @override
  String get markAsRestDay => '標記為休息日';

  @override
  String get restDayDescription => '凍結今日連續紀錄，不影響您的穩定度。';

  @override
  String get privateNoteLabel => '當日私密筆記（於裝置本機加密）';

  @override
  String get privateNoteHint => '例如：下班後輕鬆運動…';

  @override
  String get saveNote => '儲存筆記';

  @override
  String get emptyTodayTitle => '開啟你的第一條習慣線';

  @override
  String get emptyTodayBody => '建立每日或彈性每週習慣。每完成一天，就會點亮你的熱力圖。';

  @override
  String get createFirstHabit => '建立第一個習慣';

  @override
  String get heatmapTitle => '熱力圖';

  @override
  String get range16Weeks => '16 週';

  @override
  String get range1Year => '1 年';

  @override
  String get filterGlobal => '全部';

  @override
  String get globalHeatmapTitle => '整體習慣線';

  @override
  String get tapDayToEdit => '點擊日期即可編輯';

  @override
  String get metricConsistency => '穩定度';

  @override
  String get metricLast30Days => '過去 30 天';

  @override
  String get metricCurrentStreak => '目前連續';

  @override
  String get metricBestStreak => '最佳連續';

  @override
  String get metricAllTime => '歷史紀錄';

  @override
  String daysCompact(int count) {
    return '$count天';
  }

  @override
  String get retroactiveEditHint => '補記編輯 · 點擊以勾選或取消';

  @override
  String get noActiveHabits => '目前沒有進行中的習慣。';

  @override
  String get removePause => '取消休息';

  @override
  String get restAction => '休息日';

  @override
  String get legendLess => '少';

  @override
  String get legendMore => '多';

  @override
  String get legendShield => '護盾';

  @override
  String get weekdayMon => '一';

  @override
  String get weekdayTue => '二';

  @override
  String get weekdayWed => '三';

  @override
  String get weekdayThu => '四';

  @override
  String get weekdayFri => '五';

  @override
  String get weekdaySat => '六';

  @override
  String get weekdaySun => '日';

  @override
  String get habitsTitle => '習慣';

  @override
  String get securitySettingsTooltip => '安全性與設定';

  @override
  String errorGeneric(String error) {
    return '錯誤：$error';
  }

  @override
  String get noHabitsYet => '您尚未建立任何習慣。';

  @override
  String activeSection(int count) {
    return '進行中 ($count)';
  }

  @override
  String archivedSection(int count) {
    return '已封存 ($count)';
  }

  @override
  String get actionEdit => '編輯';

  @override
  String get actionRestore => '還原';

  @override
  String get actionArchive => '封存';

  @override
  String get actionDelete => '刪除';

  @override
  String get scheduleEveryDay => '每天';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每週 $count 天',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每週 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · 護盾開啟';

  @override
  String get appearanceAndSecurity => '外觀與安全性';

  @override
  String get themeSystem => '系統';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get languageSection => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get biometricLockTitle => '生物辨識鎖定';

  @override
  String get biometricLockSubtitle => '開啟 Hilo 時需要指紋或臉部辨識。';

  @override
  String get screenPrivacyTitle => '畫面保護 (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle => '在最近使用的應用程式中隱藏內容並封鎖螢幕截圖。';

  @override
  String get widgetPrivacyTitle => 'Android 小工具隱私模式';

  @override
  String get widgetPrivacySubtitle => '在主畫面上隱藏習慣名稱。';

  @override
  String get exportBackupTitle => '匯出加密備份 (.hilo)';

  @override
  String get exportBackupSubtitle => '使用您的密碼進行本機 AES-256-GCM 加密。';

  @override
  String get importBackupTitle => '匯入加密備份';

  @override
  String get importBackupSubtitle => '從 .hilo 文字還原習慣與歷史紀錄。';

  @override
  String get backupPasswordTitle => '備份密碼';

  @override
  String get backupPasswordHint => '至少 8 個字元';

  @override
  String get actionCancel => '取消';

  @override
  String get actionEncrypt => '加密';

  @override
  String get backupCopiedSnack => '已將 AES-256 加密備份複製到剪貼簿。';

  @override
  String get importBackupDialogTitle => '匯入 .hilo 備份';

  @override
  String get encryptedContentLabel => '加密內容 (.hilo)';

  @override
  String get passwordLabel => '密碼';

  @override
  String get actionImport => '匯入';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已成功匯入 $count 個習慣。',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => '新增習慣';

  @override
  String get editHabitTitle => '編輯習慣';

  @override
  String get habitNameLabel => '習慣名稱';

  @override
  String get habitNameHint => '例如：閱讀 20 分鐘、運動、冥想';

  @override
  String get habitTypeBinary => '是 / 否';

  @override
  String get habitTypeQuantitative => '數量';

  @override
  String get dailyTargetLabel => '每日目標';

  @override
  String get unitLabel => '單位';

  @override
  String get unitHint => '分鐘、杯、公里';

  @override
  String get defaultUnitValue => '杯';

  @override
  String get flexibleFrequencyLabel => '彈性頻率';

  @override
  String get freqDaily => '每日';

  @override
  String get freqSpecificDays => '指定日';

  @override
  String get freqWeekly => '每週';

  @override
  String get colorAndIconLabel => '顏色與圖示';

  @override
  String get autoShieldsTitle => '自動寬限護盾';

  @override
  String get autoShieldsSubtitle => '每完成 7 天獲得 1 個護盾，自動保護您的連續紀錄。';

  @override
  String get createHabitButton => '建立習慣';

  @override
  String get saveChangesButton => '儲存變更';

  @override
  String get invalidTargetError => '請輸入大於 0 的有效數字。';

  @override
  String get emptyHabitNameError => '習慣名稱不可為空。';

  @override
  String get habitNameTooLongError => '習慣名稱不得超過 60 個字元。';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => '今日';

  @override
  String get navHeatmap => '熱力圖';

  @override
  String get navHabits => '習慣';

  @override
  String get newHabitTooltip => '新增習慣';

  @override
  String get lockedTitle => 'Hilo 已鎖定';

  @override
  String get unlockButton => '解鎖';

  @override
  String get biometricReason => '解鎖 Hilo 以存取您的習慣';

  @override
  String get biometricUnavailableError => '此裝置無法使用生物辨識或已撤銷權限。';

  @override
  String todayHeader(String date) {
    return '今日 · $date';
  }

  @override
  String get todayLabel => '今日';

  @override
  String get completeLabel => '全部完成！';

  @override
  String get todayHabitsSection => '今日習慣';

  @override
  String errorLoadingHabits(String error) {
    return '載入習慣時發生錯誤：$error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個護盾',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => '減 1';

  @override
  String get addOneTooltip => '加 1';

  @override
  String get dayOptionsTooltip => '當日選項';

  @override
  String get restDaySubtitle => '休息日 · 連續紀錄受保護';

  @override
  String get freeDaySubtitle => '自由日 · 今日可選';

  @override
  String streakShort(int count) {
    return '連續 $count 天';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '本週 $completed/$target';
  }

  @override
  String get removeRestDay => '取消休息日';

  @override
  String get markAsRestDay => '標記為休息日';

  @override
  String get restDayDescription => '凍結今日連續紀錄，不影響您的穩定度。';

  @override
  String get privateNoteLabel => '當日私密筆記（於裝置本機加密）';

  @override
  String get privateNoteHint => '例如：下班後輕鬆運動…';

  @override
  String get saveNote => '儲存筆記';

  @override
  String get emptyTodayTitle => '開啟你的第一條習慣線';

  @override
  String get emptyTodayBody => '建立每日或彈性每週習慣。每完成一天，就會點亮你的熱力圖。';

  @override
  String get createFirstHabit => '建立第一個習慣';

  @override
  String get heatmapTitle => '熱力圖';

  @override
  String get range16Weeks => '16 週';

  @override
  String get range1Year => '1 年';

  @override
  String get filterGlobal => '全部';

  @override
  String get globalHeatmapTitle => '整體習慣線';

  @override
  String get tapDayToEdit => '點擊日期即可編輯';

  @override
  String get metricConsistency => '穩定度';

  @override
  String get metricLast30Days => '過去 30 天';

  @override
  String get metricCurrentStreak => '目前連續';

  @override
  String get metricBestStreak => '最佳連續';

  @override
  String get metricAllTime => '歷史紀錄';

  @override
  String daysCompact(int count) {
    return '$count天';
  }

  @override
  String get retroactiveEditHint => '補記編輯 · 點擊以勾選或取消';

  @override
  String get noActiveHabits => '目前沒有進行中的習慣。';

  @override
  String get removePause => '取消休息';

  @override
  String get restAction => '休息日';

  @override
  String get legendLess => '少';

  @override
  String get legendMore => '多';

  @override
  String get legendShield => '護盾';

  @override
  String get weekdayMon => '一';

  @override
  String get weekdayTue => '二';

  @override
  String get weekdayWed => '三';

  @override
  String get weekdayThu => '四';

  @override
  String get weekdayFri => '五';

  @override
  String get weekdaySat => '六';

  @override
  String get weekdaySun => '日';

  @override
  String get habitsTitle => '習慣';

  @override
  String get securitySettingsTooltip => '安全性與設定';

  @override
  String errorGeneric(String error) {
    return '錯誤：$error';
  }

  @override
  String get noHabitsYet => '您尚未建立任何習慣。';

  @override
  String activeSection(int count) {
    return '進行中 ($count)';
  }

  @override
  String archivedSection(int count) {
    return '已封存 ($count)';
  }

  @override
  String get actionEdit => '編輯';

  @override
  String get actionRestore => '還原';

  @override
  String get actionArchive => '封存';

  @override
  String get actionDelete => '刪除';

  @override
  String get scheduleEveryDay => '每天';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每週 $count 天',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每週 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · 護盾開啟';

  @override
  String get appearanceAndSecurity => '外觀與安全性';

  @override
  String get themeSystem => '系統';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get languageSection => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get biometricLockTitle => '生物辨識鎖定';

  @override
  String get biometricLockSubtitle => '開啟 Hilo 時需要指紋或臉部辨識。';

  @override
  String get screenPrivacyTitle => '畫面保護 (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle => '在最近使用的應用程式中隱藏內容並封鎖螢幕截圖。';

  @override
  String get widgetPrivacyTitle => 'Android 小工具隱私模式';

  @override
  String get widgetPrivacySubtitle => '在主畫面上隱藏習慣名稱。';

  @override
  String get exportBackupTitle => '匯出加密備份 (.hilo)';

  @override
  String get exportBackupSubtitle => '使用您的密碼進行本機 AES-256-GCM 加密。';

  @override
  String get importBackupTitle => '匯入加密備份';

  @override
  String get importBackupSubtitle => '從 .hilo 文字還原習慣與歷史紀錄。';

  @override
  String get backupPasswordTitle => '備份密碼';

  @override
  String get backupPasswordHint => '至少 8 個字元';

  @override
  String get actionCancel => '取消';

  @override
  String get actionEncrypt => '加密';

  @override
  String get backupCopiedSnack => '已將 AES-256 加密備份複製到剪貼簿。';

  @override
  String get importBackupDialogTitle => '匯入 .hilo 備份';

  @override
  String get encryptedContentLabel => '加密內容 (.hilo)';

  @override
  String get passwordLabel => '密碼';

  @override
  String get actionImport => '匯入';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已成功匯入 $count 個習慣。',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => '新增習慣';

  @override
  String get editHabitTitle => '編輯習慣';

  @override
  String get habitNameLabel => '習慣名稱';

  @override
  String get habitNameHint => '例如：閱讀 20 分鐘、運動、冥想';

  @override
  String get habitTypeBinary => '是 / 否';

  @override
  String get habitTypeQuantitative => '數量';

  @override
  String get dailyTargetLabel => '每日目標';

  @override
  String get unitLabel => '單位';

  @override
  String get unitHint => '分鐘、杯、公里';

  @override
  String get defaultUnitValue => '杯';

  @override
  String get flexibleFrequencyLabel => '彈性頻率';

  @override
  String get freqDaily => '每日';

  @override
  String get freqSpecificDays => '指定日';

  @override
  String get freqWeekly => '每週';

  @override
  String get colorAndIconLabel => '顏色與圖示';

  @override
  String get autoShieldsTitle => '自動寬限護盾';

  @override
  String get autoShieldsSubtitle => '每完成 7 天獲得 1 個護盾，自動保護您的連續紀錄。';

  @override
  String get createHabitButton => '建立習慣';

  @override
  String get saveChangesButton => '儲存變更';

  @override
  String get invalidTargetError => '請輸入大於 0 的有效數字。';

  @override
  String get emptyHabitNameError => '習慣名稱不可為空。';

  @override
  String get habitNameTooLongError => '習慣名稱不得超過 60 個字元。';
}
