// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => '今日';

  @override
  String get navHeatmap => 'ヒートマップ';

  @override
  String get navHabits => '習慣';

  @override
  String get newHabitTooltip => '新しい習慣';

  @override
  String get lockedTitle => 'Hiloはロックされています';

  @override
  String get unlockButton => 'ロック解除';

  @override
  String get biometricReason => '習慣にアクセスするためにHiloのロックを解除してください';

  @override
  String get biometricUnavailableError => 'この端末では生体認証が利用できないか、無効化されています。';

  @override
  String todayHeader(String date) {
    return '今日 · $date';
  }

  @override
  String get todayLabel => '今日';

  @override
  String get completeLabel => '達成！';

  @override
  String get todayHabitsSection => '今日の習慣';

  @override
  String errorLoadingHabits(String error) {
    return '習慣の読み込みエラー: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'シールド$count個',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => '1減らす';

  @override
  String get addOneTooltip => '1増やす';

  @override
  String get dayOptionsTooltip => '日のオプション';

  @override
  String get restDaySubtitle => '休息日 · ストリーク保護中';

  @override
  String get freeDaySubtitle => 'お休み · 今日は任意';

  @override
  String streakShort(int count) {
    return '連続$count日';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '今週 $completed/$target';
  }

  @override
  String get removeRestDay => '休息日を解除';

  @override
  String get markAsRestDay => '休息日としてマーク';

  @override
  String get restDayDescription => '継続率を下げずに今日のストリークを一時停止します。';

  @override
  String get privateNoteLabel => '今日のプライベートメモ（端末内で暗号化）';

  @override
  String get privateNoteHint => '例：仕事後に軽く運動した…';

  @override
  String get saveNote => 'メモを保存';

  @override
  String get emptyTodayTitle => '最初の糸を紡ごう';

  @override
  String get emptyTodayBody => '毎日または柔軟な週次の習慣を作成しましょう。達成するたびにヒートマップが色づきます。';

  @override
  String get createFirstHabit => '最初の習慣を作成';

  @override
  String get heatmapTitle => 'ヒートマップ';

  @override
  String get range16Weeks => '16週';

  @override
  String get range1Year => '1年';

  @override
  String get filterGlobal => '全体';

  @override
  String get globalHeatmapTitle => '全体のアクティビティ';

  @override
  String get tapDayToEdit => '日付をタップして編集';

  @override
  String get metricConsistency => '継続率';

  @override
  String get metricLast30Days => '過去30日間';

  @override
  String get metricCurrentStreak => '現在の連続';

  @override
  String get metricBestStreak => '最長記録';

  @override
  String get metricAllTime => '全期間';

  @override
  String daysCompact(int count) {
    return '$count日';
  }

  @override
  String get retroactiveEditHint => '過去の記録を編集 · タップで達成を切り替え';

  @override
  String get noActiveHabits => 'アクティブな習慣がありません。';

  @override
  String get removePause => '解除';

  @override
  String get restAction => '休息日';

  @override
  String get legendLess => '少';

  @override
  String get legendMore => '多';

  @override
  String get legendShield => 'シールド';

  @override
  String get weekdayMon => '月';

  @override
  String get weekdayTue => '火';

  @override
  String get weekdayWed => '水';

  @override
  String get weekdayThu => '木';

  @override
  String get weekdayFri => '金';

  @override
  String get weekdaySat => '土';

  @override
  String get weekdaySun => '日';

  @override
  String get habitsTitle => '習慣';

  @override
  String get securitySettingsTooltip => 'セキュリティと設定';

  @override
  String errorGeneric(String error) {
    return 'エラー: $error';
  }

  @override
  String get noHabitsYet => 'まだ習慣が作成されていません。';

  @override
  String activeSection(int count) {
    return 'アクティブ ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'アーカイブ済み ($count)';
  }

  @override
  String get actionEdit => '編集';

  @override
  String get actionRestore => '復元';

  @override
  String get actionArchive => 'アーカイブ';

  @override
  String get actionDelete => '削除';

  @override
  String get scheduleEveryDay => '毎日';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週$count日',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週$count回',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · シールド有効';

  @override
  String get appearanceAndSecurity => '外観とセキュリティ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get languageSection => '言語';

  @override
  String get languageSystem => 'システム設定に従う';

  @override
  String get biometricLockTitle => '生体認証ロック';

  @override
  String get biometricLockSubtitle => 'Hiloを開くときに指紋または顔認証を要求します。';

  @override
  String get screenPrivacyTitle => '画面保護 (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle => '最近使ったアプリで内容を隠し、スクリーンショットを防止します。';

  @override
  String get widgetPrivacyTitle => 'Androidウィジェットのプライバシーモード';

  @override
  String get widgetPrivacySubtitle => 'ホーム画面で習慣名を非表示にします。';

  @override
  String get exportBackupTitle => '暗号化バックアップをエクスポート (.hilo)';

  @override
  String get exportBackupSubtitle => 'パスワードによるローカルAES-256-GCM暗号化。';

  @override
  String get importBackupTitle => '暗号化バックアップをインポート';

  @override
  String get importBackupSubtitle => '.hiloテキストから習慣と履歴を復元します。';

  @override
  String get backupPasswordTitle => 'バックアップのパスワード';

  @override
  String get backupPasswordHint => '8文字以上';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionEncrypt => '暗号化';

  @override
  String get backupCopiedSnack => 'AES-256暗号化バックアップをクリップボードにコピーしました。';

  @override
  String get importBackupDialogTitle => '.hiloバックアップをインポート';

  @override
  String get encryptedContentLabel => '暗号化データ (.hilo)';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get actionImport => 'インポート';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の習慣をインポートしました。',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => '新しい習慣';

  @override
  String get editHabitTitle => '習慣を編集';

  @override
  String get habitNameLabel => '習慣名';

  @override
  String get habitNameHint => '例：20分読書、運動、瞑想';

  @override
  String get habitTypeBinary => 'はい / いいえ';

  @override
  String get habitTypeQuantitative => '数値目標';

  @override
  String get dailyTargetLabel => '1日の目標';

  @override
  String get unitLabel => '単位';

  @override
  String get unitHint => '分、杯、km';

  @override
  String get defaultUnitValue => '杯';

  @override
  String get flexibleFrequencyLabel => '柔軟な頻度';

  @override
  String get freqDaily => '毎日';

  @override
  String get freqSpecificDays => '曜日';

  @override
  String get freqWeekly => '週回数';

  @override
  String get colorAndIconLabel => 'カラーとアイコン';

  @override
  String get autoShieldsTitle => '自動グレースシールド';

  @override
  String get autoShieldsSubtitle => '7日達成ごとにシールドを1つ獲得し、ストリークを自動で守ります。';

  @override
  String get createHabitButton => '習慣を作成';

  @override
  String get saveChangesButton => '変更を保存';

  @override
  String get invalidTargetError => '0より大きい有効な数値を入力してください。';

  @override
  String get emptyHabitNameError => '習慣名を入力してください。';

  @override
  String get habitNameTooLongError => '習慣名は60文字以内で入力してください。';
}
