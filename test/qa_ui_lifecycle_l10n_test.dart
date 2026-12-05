import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hilo/core/clock/clock.dart';
import 'package:hilo/core/database/hilo_database.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/error/result.dart';
import 'package:hilo/core/l10n/supported_locales.dart';
import 'package:hilo/core/security/backup_crypto_service.dart';
import 'package:hilo/core/security/biometric_guard.dart';
import 'package:hilo/core/security/secure_key_store.dart';
import 'package:hilo/features/backup/application/backup_service.dart';
import 'package:hilo/features/habits/domain/habit.dart';
import 'package:hilo/features/habits/domain/habit_repository.dart';
import 'package:hilo/features/habits/infrastructure/drift_habit_repository.dart';
import 'package:hilo/features/tracking/domain/habit_log.dart';
import 'package:hilo/features/tracking/infrastructure/drift_log_repository.dart';
import 'package:hilo/features/widget_sync/domain/widget_snapshot.dart';
import 'package:hilo/main.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

final class _FixedClock implements Clock {
  const _FixedClock(this._now);
  final DateTime _now;

  @override
  DateTime now() => _now;

  @override
  LocalDate today() => LocalDate.fromDateTime(_now);
}

final class _FakeWidgetBridge implements WidgetBridgePort {
  int syncCount = 0;

  @override
  Future<Result<void, AppFailure>> pushSnapshot(WidgetSnapshot snapshot) async {
    syncCount++;
    return const Success(null);
  }
}

final class _FakeKeyStore implements SecureKeyStorePort {
  _FakeKeyStore({this.biometric = false, this.localeTag});

  bool biometric;
  bool screenPrivacy = false;
  bool widgetPrivacy = false;
  String? localeTag;

  @override
  Future<String> getOrCreateDatabaseKey() async =>
      '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';

  @override
  Future<bool> isBiometricLockEnabled() async => biometric;

  @override
  Future<void> setBiometricLockEnabled(bool enabled) async =>
      biometric = enabled;

  @override
  Future<bool> isScreenPrivacyEnabled() async => screenPrivacy;

  @override
  Future<void> setScreenPrivacyEnabled(bool enabled) async =>
      screenPrivacy = enabled;

  @override
  Future<bool> isWidgetPrivacyModeEnabled() async => widgetPrivacy;

  @override
  Future<void> setWidgetPrivacyModeEnabled(bool enabled) async =>
      widgetPrivacy = enabled;

  @override
  Future<String?> getPreferredLocaleTag() async => localeTag;

  @override
  Future<void> setPreferredLocaleTag(String? tag) async => localeTag = tag;
}

final class _FakeBiometricGuard extends BiometricGuard {
  _FakeBiometricGuard(this.outcome);

  final BiometricAuthOutcome outcome;

  @override
  Future<BiometricAuthOutcome> authenticate({
    required String localizedReason,
  }) async =>
      outcome;
}

final class _SlowHabitRepo implements HabitRepository {
  final _habits = <String, Habit>{};
  final _controller = StreamController<List<Habit>>.broadcast();

  void seed(Habit h) {
    _habits[h.id] = h;
    _controller.add(_habits.values.toList());
  }

  @override
  Stream<List<Habit>> watchActiveHabits() async* {
    yield _habits.values.where((h) => !h.isArchived).toList();
    yield* _controller.stream
        .map((list) => list.where((h) => !h.isArchived).toList());
  }

  @override
  Stream<List<Habit>> watchAllHabits() async* {
    yield _habits.values.toList();
    yield* _controller.stream;
  }

  @override
  Future<List<Habit>> getActiveHabits() async =>
      _habits.values.where((h) => !h.isArchived).toList();

  @override
  Future<List<Habit>> getAllHabits() async => _habits.values.toList();

  @override
  Future<Habit?> getById(String id) async => _habits[id];

  @override
  Future<Result<Habit, AppFailure>> save(Habit habit) async {
    _habits[habit.id] = habit;
    _controller.add(_habits.values.toList());
    return Success(habit);
  }

  @override
  Future<Result<void, AppFailure>> setArchived(String id, bool archived) async {
    final h = _habits[id];
    if (h != null) {
      _habits[id] = h.copyWith(isArchived: archived);
      _controller.add(_habits.values.toList());
    }
    return const Success(null);
  }

  @override
  Future<Result<void, AppFailure>> delete(String id) async {
    _habits.remove(id);
    _controller.add(_habits.values.toList());
    return const Success(null);
  }

  Future<void> dispose() => _controller.close();
}

final class _DelayedLogRepo implements LogRepository {
  _DelayedLogRepo({this.writeDelay = Duration.zero});

  final Duration writeDelay;
  final _logs = <String, HabitLog>{};
  final _controller = StreamController<List<HabitLog>>.broadcast();
  int upsertCalls = 0;

  String _key(String habitId, LocalDate date) =>
      '$habitId::${date.toIsoString()}';

  @override
  Stream<List<HabitLog>> watchLogsInRange(LocalDate from, LocalDate to) async* {
    yield _logs.values.toList();
    yield* _controller.stream;
  }

  @override
  Future<List<HabitLog>> getLogsInRange(LocalDate from, LocalDate to) async =>
      _logs.values.toList();

  @override
  Future<List<HabitLog>> getAllLogs() async => _logs.values.toList();

  @override
  Future<HabitLog?> getLogForHabitOnDate(String habitId, LocalDate date) async {
    if (writeDelay > Duration.zero) {
      await Future<void>.delayed(writeDelay);
    }
    return _logs[_key(habitId, date)];
  }

  @override
  Future<Result<HabitLog, AppFailure>> upsertLog(HabitLog log) async {
    upsertCalls++;
    _logs[_key(log.habitId, log.date)] = log;
    _controller.add(_logs.values.toList());
    return Success(log);
  }

  @override
  Future<Result<void, AppFailure>> deleteLog(
    String habitId,
    LocalDate date,
  ) async {
    _logs.remove(_key(habitId, date));
    _controller.add(_logs.values.toList());
    return const Success(null);
  }

  Future<void> dispose() => _controller.close();
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  group('QA UI/Adaptability: Resolutions, Rotations & 200% Font Scale', () {
    final viewports = <String, Size>{
      'Small Phone 360dp Portrait': const Size(360, 800),
      'Small Phone 360dp Landscape': const Size(800, 360),
      'Standard Phone 411dp Portrait': const Size(411, 915),
      'Tablet 840dp Portrait': const Size(840, 1180),
      'Tablet 840dp Landscape': const Size(1180, 840),
    };

    for (final entry in viewports.entries) {
      testWidgets(
        'renders all tabs cleanly without overflow on ${entry.key} at 200% font scale',
        (tester) async {
          final habitRepo = _SlowHabitRepo();
          final logRepo = _DelayedLogRepo();
          final bridge = _FakeWidgetBridge();
          final keyStore = _FakeKeyStore(localeTag: 'en');
          final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

          habitRepo.seed(
            const Habit(
              id: 'h-binary',
              name: 'Morning Meditation & Breathwork Session',
              iconKey: 'meditation',
              colorHex: '#158052',
              type: HabitType.binary,
              targetValue: 1,
              schedule: DailySchedule(),
              allowShields: true,
              sortOrder: 0,
              isArchived: false,
              createdAt: LocalDate(2026, 11, 1),
            ),
          );
          habitRepo.seed(
            Habit(
              id: 'h-quant',
              name: 'Drink Water Hydration Goal 💧',
              iconKey: 'water',
              colorHex: '#2563EB',
              type: HabitType.quantitative,
              targetValue: 8,
              unit: 'cups',
              schedule: TimesPerWeekSchedule(5),
              allowShields: true,
              sortOrder: 1,
              isArchived: false,
              createdAt: const LocalDate(2026, 11, 1),
            ),
          );

          tester.view.physicalSize = entry.value;
          tester.view.devicePixelRatio = 1.0;
          tester.platformDispatcher.textScaleFactorTestValue = 2.0;

          addTearDown(() async {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
            tester.platformDispatcher.clearTextScaleFactorTestValue();
            await habitRepo.dispose();
            await logRepo.dispose();
          });

          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                habitRepositoryProvider.overrideWithValue(habitRepo),
                logRepositoryProvider.overrideWithValue(logRepo),
                widgetBridgeProvider.overrideWithValue(bridge),
                secureKeyStoreProvider.overrideWithValue(keyStore),
                clockProvider.overrideWithValue(clock),
                initialLocaleTagProvider.overrideWithValue('en'),
              ],
              child: const HiloApp(),
            ),
          );
          await tester.pumpAndSettle();

          // Tab 1: Today (scroll if needed on short landscape viewports @ 200%)
          await tester.scrollUntilVisible(
            find.text('Morning Meditation & Breathwork Session'),
            120,
            scrollable: find.byType(Scrollable).first,
          );
          expect(
            find.text('Morning Meditation & Breathwork Session'),
            findsOneWidget,
          );

          // Tab 2: Heatmap
          await tester.tap(find.byIcon(Icons.grid_view_outlined));
          await tester.pumpAndSettle();
          expect(find.text('Your Global Thread'), findsOneWidget);

          // Tab 3: Habits + Settings sheet
          await tester.tap(find.byIcon(Icons.tune_outlined));
          await tester.pumpAndSettle();
          await tester.tap(find.byIcon(Icons.shield_outlined));
          await tester.pumpAndSettle();
          expect(find.text('Appearance & Security'), findsOneWidget);

          // Close settings
          Navigator.of(tester.element(find.text('Appearance & Security'))).pop();
          await tester.pumpAndSettle();
        },
      );
    }

    testWidgets('preserves active tab state across Portrait -> Landscape rotation',
        (tester) async {
      final habitRepo = _SlowHabitRepo();
      final logRepo = _DelayedLogRepo();
      final bridge = _FakeWidgetBridge();
      final keyStore = _FakeKeyStore(localeTag: 'en');
      final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

      tester.view.physicalSize = const Size(411, 915);
      tester.view.devicePixelRatio = 1.0;

      addTearDown(() async {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        await habitRepo.dispose();
        await logRepo.dispose();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            habitRepositoryProvider.overrideWithValue(habitRepo),
            logRepositoryProvider.overrideWithValue(logRepo),
            widgetBridgeProvider.overrideWithValue(bridge),
            secureKeyStoreProvider.overrideWithValue(keyStore),
            clockProvider.overrideWithValue(clock),
            initialLocaleTagProvider.overrideWithValue('en'),
          ],
          child: const HiloApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Heatmap tab
      await tester.tap(find.byIcon(Icons.grid_view_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Your Global Thread'), findsOneWidget);

      // Rotate to Landscape
      tester.view.physicalSize = const Size(915, 411);
      await tester.pumpAndSettle();

      // Still on Heatmap tab
      expect(find.text('Your Global Thread'), findsOneWidget);
    });
  });

  group('Localization (9 Locales), Persistence & Arabic RTL', () {
    testWidgets('in-app language selector switches to Arabic RTL and persists',
        (tester) async {
      final habitRepo = _SlowHabitRepo();
      final logRepo = _DelayedLogRepo();
      final bridge = _FakeWidgetBridge();
      final keyStore = _FakeKeyStore(localeTag: 'en');
      final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

      addTearDown(() async {
        await habitRepo.dispose();
        await logRepo.dispose();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            habitRepositoryProvider.overrideWithValue(habitRepo),
            logRepositoryProvider.overrideWithValue(logRepo),
            widgetBridgeProvider.overrideWithValue(bridge),
            secureKeyStoreProvider.overrideWithValue(keyStore),
            clockProvider.overrideWithValue(clock),
            initialLocaleTagProvider.overrideWithValue('en'),
          ],
          child: const HiloApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Navigate to Habits -> Settings -> Language -> العربية
      await tester.tap(find.byIcon(Icons.tune_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.shield_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('العربية'),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.ensureVisible(find.text('العربية'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('العربية'));
      await tester.pumpAndSettle();

      // Persisted in keyStore
      expect(await keyStore.getPreferredLocaleTag(), 'ar');

      // Directionality is now RTL
      final direction = Directionality.of(
        tester.element(find.byType(Scaffold).first),
      );
      expect(direction, TextDirection.rtl);
      expect(find.text('المظهر والأمان'), findsOneWidget);
    });

    for (final option in HiloLocales.options) {
      testWidgets('boots cleanly in locale ${option.tag} (${option.nativeName})',
          (tester) async {
        final habitRepo = _SlowHabitRepo();
        final logRepo = _DelayedLogRepo();
        final bridge = _FakeWidgetBridge();
        final keyStore = _FakeKeyStore(localeTag: option.tag);
        final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

        addTearDown(() async {
          await habitRepo.dispose();
          await logRepo.dispose();
        });

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              habitRepositoryProvider.overrideWithValue(habitRepo),
              logRepositoryProvider.overrideWithValue(logRepo),
              widgetBridgeProvider.overrideWithValue(bridge),
              secureKeyStoreProvider.overrideWithValue(keyStore),
              clockProvider.overrideWithValue(clock),
              initialLocaleTagProvider.overrideWithValue(option.tag),
            ],
            child: const HiloApp(),
          ),
        );
        await tester.pumpAndSettle();

        final expectedDirection = option.tag == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr;
        expect(
          Directionality.of(tester.element(find.byType(Scaffold).first)),
          expectedDirection,
        );
      });
    }
  });

  group('Lifecycle, Process Death & Biometric Revocation', () {
    testWidgets('restores active tab across Process Death (restartAndRestore)',
        (tester) async {
      final habitRepo = _SlowHabitRepo();
      final logRepo = _DelayedLogRepo();
      final bridge = _FakeWidgetBridge();
      final keyStore = _FakeKeyStore(localeTag: 'en');
      final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

      addTearDown(() async {
        await habitRepo.dispose();
        await logRepo.dispose();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            habitRepositoryProvider.overrideWithValue(habitRepo),
            logRepositoryProvider.overrideWithValue(logRepo),
            widgetBridgeProvider.overrideWithValue(bridge),
            secureKeyStoreProvider.overrideWithValue(keyStore),
            clockProvider.overrideWithValue(clock),
            initialLocaleTagProvider.overrideWithValue('en'),
          ],
          child: const HiloApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Heatmap tab (index 1)
      await tester.tap(find.byIcon(Icons.grid_view_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Your Global Thread'), findsOneWidget);

      // Simulate Android Process Death + state restoration
      await tester.restartAndRestore();
      await tester.pumpAndSettle();

      expect(find.text('Your Global Thread'), findsOneWidget);
    });

    testWidgets(
      'gracefully unlocks and disables lock when biometric permission is revoked',
      (tester) async {
        final habitRepo = _SlowHabitRepo();
        final logRepo = _DelayedLogRepo();
        final bridge = _FakeWidgetBridge();
        final keyStore = _FakeKeyStore(biometric: true, localeTag: 'en');
        final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

        addTearDown(() async {
          await habitRepo.dispose();
          await logRepo.dispose();
        });

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              habitRepositoryProvider.overrideWithValue(habitRepo),
              logRepositoryProvider.overrideWithValue(logRepo),
              widgetBridgeProvider.overrideWithValue(bridge),
              secureKeyStoreProvider.overrideWithValue(keyStore),
              biometricGuardProvider.overrideWithValue(
                _FakeBiometricGuard(BiometricAuthOutcome.unavailable),
              ),
              clockProvider.overrideWithValue(clock),
              initialLocaleTagProvider.overrideWithValue('en'),
            ],
            child: const HiloApp(requireBiometricOnStart: true),
          ),
        );
        await tester.pumpAndSettle();

        // User is NOT trapped on lock screen, and biometric lock pref is cleared
        expect(find.text('Hilo is locked'), findsNothing);
        expect(find.text('Start your first thread'), findsOneWidget);
        expect(await keyStore.isBiometricLockEnabled(), isFalse);
      },
    );
  });

  group('Edge Cases: Double-Tap Debounce & Extreme Emoji Inputs', () {
    test('double-tap on binary habit is debounced while write is in-flight',
        () async {
      final habitRepo = _SlowHabitRepo();
      final logRepo = _DelayedLogRepo(
        writeDelay: const Duration(milliseconds: 40),
      );
      final bridge = _FakeWidgetBridge();
      final keyStore = _FakeKeyStore();
      final clock = _FixedClock(DateTime(2026, 11, 21, 9, 0));

      final container = ProviderContainer(
        overrides: [
          habitRepositoryProvider.overrideWithValue(habitRepo),
          logRepositoryProvider.overrideWithValue(logRepo),
          widgetBridgeProvider.overrideWithValue(bridge),
          secureKeyStoreProvider.overrideWithValue(keyStore),
          clockProvider.overrideWithValue(clock),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await habitRepo.dispose();
        await logRepo.dispose();
      });

      const habit = Habit(
        id: 'h-1',
        name: 'Run',
        iconKey: 'fitness',
        colorHex: '#158052',
        type: HabitType.binary,
        targetValue: 1,
        schedule: DailySchedule(),
        allowShields: true,
        sortOrder: 0,
        isArchived: false,
        createdAt: LocalDate(2026, 11, 1),
      );

      final controller = container.read(trackingControllerProvider);
      // Fire two rapid concurrent taps
      await Future.wait([
        controller.toggleBinaryHabit(habit, const LocalDate(2026, 11, 21)),
        controller.toggleBinaryHabit(habit, const LocalDate(2026, 11, 21)),
      ]);

      // Second concurrent tap was ignored; habit was toggled exactly once
      expect(logRepo.upsertCalls, 1);
      final log = await logRepo.getLogForHabitOnDate(
        habit.id,
        const LocalDate(2026, 11, 21),
      );
      expect(log?.isCompleted, isTrue);
    });

    test('BackupService truncates extreme emoji note without splitting UTF-16 surrogates',
        () async {
      final db = HiloDatabase.inMemory();
      addTearDown(db.close);

      final habitRepo = DriftHabitRepository(db);
      final logRepo = DriftLogRepository(db);
      final crypto = BackupCryptoService(pbkdf2Iterations: 10000);
      final service = BackupService(
        habitRepository: habitRepo,
        logRepository: logRepo,
        cryptoService: crypto,
        clock: _FixedClock(DateTime(2026, 11, 21)),
      );

      // 1 ASCII char + 300 fire emojis (each emoji is 2 UTF-16 code units),
      // so index 500 falls right between a high and low surrogate!
      final emojiNote = 'X${'🔥' * 300}';
      final payload = <String, dynamic>{
        'habits': [
          {
            'id': '550e8400-e29b-41d4-a716-446655440000',
            'name': '🔥 Daily Focus',
            'colorHex': '#158052',
            'type': 'binary',
            'targetValue': 1,
          },
        ],
        'logs': [
          {
            'id': 'log-emoji',
            'habitId': '550e8400-e29b-41d4-a716-446655440000',
            'date': '2026-11-21',
            'status': 'completed',
            'value': 1,
            'note': emojiNote,
          },
        ],
      };

      final enc = await crypto.encryptJson(
        payload: payload,
        passphrase: 'strong-passphrase-123',
      );
      expect(enc.isSuccess, isTrue);

      final imported = await service.importEncrypted(
        encryptedEnvelope: enc.valueOrNull!,
        passphrase: 'strong-passphrase-123',
      );
      expect(imported.isSuccess, isTrue);

      final savedNote = (await logRepo.getAllLogs()).first.note!;
      expect(savedNote.length, lessThanOrEqualTo(BackupService.maxNoteLength));
      // Last code unit must NOT be an unpaired high surrogate (0xD800..0xDBFF)
      final lastUnit = savedNote.codeUnitAt(savedNote.length - 1);
      expect(lastUnit < 0xD800 || lastUnit > 0xDBFF, isTrue);
    });
  });
}
