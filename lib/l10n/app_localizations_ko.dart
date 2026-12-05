// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => '오늘';

  @override
  String get navHeatmap => '히트맵';

  @override
  String get navHabits => '습관';

  @override
  String get newHabitTooltip => '새 습관';

  @override
  String get lockedTitle => 'Hilo가 잠겨 있습니다';

  @override
  String get unlockButton => '잠금 해제';

  @override
  String get biometricReason => '습관에 접근하려면 Hilo의 잠금을 해제하세요';

  @override
  String get biometricUnavailableError =>
      '이 기기에서 생체 인증을 사용할 수 없거나 권한이 해제되었습니다.';

  @override
  String todayHeader(String date) {
    return '오늘 · $date';
  }

  @override
  String get todayLabel => '오늘';

  @override
  String get completeLabel => '완료!';

  @override
  String get todayHabitsSection => '오늘의 습관';

  @override
  String errorLoadingHabits(String error) {
    return '습관을 불러오는 중 오류 발생: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실드 $count개',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => '1 빼기';

  @override
  String get addOneTooltip => '1 더하기';

  @override
  String get dayOptionsTooltip => '오늘 옵션';

  @override
  String get restDaySubtitle => '휴식일 · 연속 기록 보호됨';

  @override
  String get freeDaySubtitle => '자유일 · 오늘 선택 사항';

  @override
  String streakShort(int count) {
    return '연속 $count일';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '이번 주 $completed/$target';
  }

  @override
  String get removeRestDay => '휴식일 해제';

  @override
  String get markAsRestDay => '휴식일로 표시';

  @override
  String get restDayDescription => '꾸준함 점수를 떨어뜨리지 않고 오늘 연속 기록을 일시 정지합니다.';

  @override
  String get privateNoteLabel => '오늘의 비공개 메모 (기기에 암호화 저장)';

  @override
  String get privateNoteHint => '예: 퇴근 후 가볍게 운동함...';

  @override
  String get saveNote => '메모 저장';

  @override
  String get emptyTodayTitle => '첫 번째 실을 이어보세요';

  @override
  String get emptyTodayBody => '매일 또는 유연한 주간 습관을 만들어 보세요. 완료한 날마다 히트맵이 밝아집니다.';

  @override
  String get createFirstHabit => '첫 습관 만들기';

  @override
  String get heatmapTitle => '히트맵';

  @override
  String get range16Weeks => '16주';

  @override
  String get range1Year => '1년';

  @override
  String get filterGlobal => '전체';

  @override
  String get globalHeatmapTitle => '전체 히트맵';

  @override
  String get tapDayToEdit => '날짜를 탭하여 편집';

  @override
  String get metricConsistency => '꾸준함';

  @override
  String get metricLast30Days => '최근 30일';

  @override
  String get metricCurrentStreak => '현재 연속';

  @override
  String get metricBestStreak => '최고 기록';

  @override
  String get metricAllTime => '전체 기간';

  @override
  String daysCompact(int count) {
    return '$count일';
  }

  @override
  String get retroactiveEditHint => '지난 기록 편집 · 탭하여 완료 상태 전환';

  @override
  String get noActiveHabits => '활성화된 습관이 없습니다.';

  @override
  String get removePause => '해제';

  @override
  String get restAction => '휴식';

  @override
  String get legendLess => '적음';

  @override
  String get legendMore => '많음';

  @override
  String get legendShield => '실드';

  @override
  String get weekdayMon => '월';

  @override
  String get weekdayTue => '화';

  @override
  String get weekdayWed => '수';

  @override
  String get weekdayThu => '목';

  @override
  String get weekdayFri => '금';

  @override
  String get weekdaySat => '토';

  @override
  String get weekdaySun => '일';

  @override
  String get habitsTitle => '습관';

  @override
  String get securitySettingsTooltip => '보안 및 설정';

  @override
  String errorGeneric(String error) {
    return '오류: $error';
  }

  @override
  String get noHabitsYet => '아직 만든 습관이 없습니다.';

  @override
  String activeSection(int count) {
    return '활성 ($count)';
  }

  @override
  String archivedSection(int count) {
    return '보관됨 ($count)';
  }

  @override
  String get actionEdit => '편집';

  @override
  String get actionRestore => '복원';

  @override
  String get actionArchive => '보관';

  @override
  String get actionDelete => '삭제';

  @override
  String get scheduleEveryDay => '매일';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '주 $count일',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '주 $count회',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · 실드 활성';

  @override
  String get appearanceAndSecurity => '테마 및 보안';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get languageSection => '언어';

  @override
  String get languageSystem => '시스템 기본값';

  @override
  String get biometricLockTitle => '생체 인증 잠금';

  @override
  String get biometricLockSubtitle => 'Hilo를 열 때 지문 또는 얼굴 인증을 요청합니다.';

  @override
  String get screenPrivacyTitle => '화면 보호 (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle => '최근 앱 목록에서 내용을 숨기고 스크린샷을 차단합니다.';

  @override
  String get widgetPrivacyTitle => 'Android 위젯 비공개 모드';

  @override
  String get widgetPrivacySubtitle => '홈 화면에서 습관 이름을 숨깁니다.';

  @override
  String get exportBackupTitle => '암호화 백업 내보내기 (.hilo)';

  @override
  String get exportBackupSubtitle => '비밀번호로 로컬 AES-256-GCM 암호화.';

  @override
  String get importBackupTitle => '암호화 백업 가져오기';

  @override
  String get importBackupSubtitle => '.hilo 텍스트에서 습관과 기록을 복원합니다.';

  @override
  String get backupPasswordTitle => '백업 비밀번호';

  @override
  String get backupPasswordHint => '최소 8자 이상';

  @override
  String get actionCancel => '취소';

  @override
  String get actionEncrypt => '암호화';

  @override
  String get backupCopiedSnack => 'AES-256 암호화 백업이 클립보드에 복사되었습니다.';

  @override
  String get importBackupDialogTitle => '.hilo 백업 가져오기';

  @override
  String get encryptedContentLabel => '암호화된 내용 (.hilo)';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get actionImport => '가져오기';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '습관 $count개를 성공적으로 가져왔습니다.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => '새 습관';

  @override
  String get editHabitTitle => '습관 편집';

  @override
  String get habitNameLabel => '습관 이름';

  @override
  String get habitNameHint => '예: 20분 독서, 운동, 명상';

  @override
  String get habitTypeBinary => '예 / 아니오';

  @override
  String get habitTypeQuantitative => '수량';

  @override
  String get dailyTargetLabel => '일일 목표';

  @override
  String get unitLabel => '단위';

  @override
  String get unitHint => '분, 잔, km';

  @override
  String get defaultUnitValue => '잔';

  @override
  String get flexibleFrequencyLabel => '유연한 빈도';

  @override
  String get freqDaily => '매일';

  @override
  String get freqSpecificDays => '요일';

  @override
  String get freqWeekly => '주간';

  @override
  String get colorAndIconLabel => '색상 및 아이콘';

  @override
  String get autoShieldsTitle => '자동 보호 실드';

  @override
  String get autoShieldsSubtitle => '7일 완료할 때마다 실드 1개를 획득해 연속 기록을 보호합니다.';

  @override
  String get createHabitButton => '습관 만들기';

  @override
  String get saveChangesButton => '변경 사항 저장';

  @override
  String get invalidTargetError => '0보다 큰 올바른 숫자를 입력하세요.';

  @override
  String get emptyHabitNameError => '습관 이름은 비워 둘 수 없습니다.';

  @override
  String get habitNameTooLongError => '습관 이름은 60자 이하여야 합니다.';
}
