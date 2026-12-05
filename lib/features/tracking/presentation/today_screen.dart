import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/clock/clock.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/l10n/supported_locales.dart';
import 'package:hilo/core/theme/hilo_theme.dart';
import 'package:hilo/features/habits/domain/habit.dart';
import 'package:hilo/features/habits/presentation/habit_icons.dart';
import 'package:hilo/features/tracking/domain/habit_log.dart';
import 'package:hilo/features/tracking/domain/schedule_strategy.dart';
import 'package:hilo/features/tracking/domain/streak_engine.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({
    super.key,
    required this.onCreateHabit,
  });

  final VoidCallback onCreateHabit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final today = ref.watch(currentDateProvider);
    final habitsAsync = ref.watch(activeHabitsProvider);
    final logsAsync = ref.watch(yearLogsProvider);
    final streakEngine = ref.watch(streakEngineProvider);

    final formattedDate = _formatLocalizedHeader(today, locale, l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          formattedDate,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: habitsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text(l10n.errorLoadingHabits('$err'))),
        data: (habits) {
          final logs = logsAsync.asData?.value ?? const <HabitLog>[];
          final todayLogs = <String, HabitLog>{
            for (final log in logs)
              if (log.date == today) log.habitId: log,
          };

          if (habits.isEmpty) {
            return _EmptyTodayView(onCreateHabit: onCreateHabit);
          }

          final scheduledHabits = habits.where((h) {
            final strategy = ScheduleStrategy.forSchedule(h.schedule);
            return strategy.isScheduledOn(today);
          }).toList();

          final completedCount = scheduledHabits
              .where((h) => todayLogs[h.id]?.isCompleted == true)
              .length;
          final totalCount = scheduledHabits.length;

          final globalStreak = streakEngine.evaluateGlobal(
            activeHabits: habits,
            logs: logs,
            today: today,
          );

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                children: [
                  _DailyProgressHeader(
                    completed: completedCount,
                    total: totalCount,
                    streakSummary: globalStreak,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.todayHabitsSection,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...habits.map((habit) {
                    final log = todayLogs[habit.id];
                    final habitStreak = streakEngine.evaluateHabit(
                      habit: habit,
                      logs: logs,
                      today: today,
                    );
                    final isScheduled =
                        ScheduleStrategy.forSchedule(habit.schedule)
                            .isScheduledOn(today);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _HabitCheckInCard(
                        habit: habit,
                        log: log,
                        streak: habitStreak,
                        isScheduledToday: isScheduled,
                        date: today,
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static String _formatLocalizedHeader(
    LocalDate date,
    Locale locale,
    AppLocalizations l10n,
  ) {
    final intlLocale = HiloLocales.intlLocaleName(locale);
    String raw;
    try {
      raw = DateFormat.MMMEd(intlLocale).format(date.toUtcDateTime());
    } catch (_) {
      raw = DateFormat.MMMEd('en').format(date.toUtcDateTime());
    }
    if (raw.isEmpty) return l10n.todayLabel;
    final firstRune = raw.runes.first;
    final firstChar = String.fromCharCode(firstRune);
    final rest = raw.substring(firstChar.length);
    return l10n.todayHeader('${firstChar.toUpperCase()}$rest');
  }
}

class _DailyProgressHeader extends StatelessWidget {
  const _DailyProgressHeader({
    required this.completed,
    required this.total,
    required this.streakSummary,
  });

  final int completed;
  final int total;
  final StreakSummary streakSummary;

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final progress = total == 0 ? 0.0 : (completed / total).clamp(0.0, 1.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 20),
        child: Column(
          children: [
            SizedBox(
              width: 112,
              height: 112,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 9,
                      strokeCap: StrokeCap.round,
                      backgroundColor: colors.border,
                      valueColor: AlwaysStoppedAnimation(colors.accentPrimary),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$completed/$total',
                            style: HiloTheme.tabularMetric.copyWith(
                              fontSize: 28,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            progress >= 1.0 && total > 0
                                ? l10n.completeLabel
                                : l10n.todayLabel,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.border),
              ),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                runSpacing: 4,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          size: 18,
                          color: colors.accentPrimary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.streakDays(streakSummary.currentStreak),
                          style: HiloTheme.tabularMetric.copyWith(
                            fontSize: 14,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '·',
                    style: TextStyle(color: colors.textSecondary),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 16,
                          color: colors.shield,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.shieldsCount(streakSummary.availableShields),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HabitCheckInCard extends ConsumerWidget {
  const _HabitCheckInCard({
    required this.habit,
    required this.log,
    required this.streak,
    required this.isScheduledToday,
    required this.date,
  });

  final Habit habit;
  final HabitLog? log;
  final StreakSummary streak;
  final bool isScheduledToday;
  final LocalDate date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final accent = HiloHabitPalette.fromHex(habit.colorHex);
    final isCompleted = log?.isCompleted == true;
    final isRestDay = log?.isRestDay == true;
    final controller = ref.read(trackingControllerProvider);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          HapticFeedback.lightImpact();
          if (habit.type == HabitType.binary) {
            await controller.toggleBinaryHabit(habit, date);
          } else {
            await controller.adjustQuantitativeHabit(habit, date, 1);
          }
        },
        onLongPress: () => _showQuickOptions(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? accent
                      : isRestDay
                          ? colors.shield.withValues(alpha: 0.16)
                          : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isCompleted
                        ? accent
                        : isRestDay
                            ? colors.shield
                            : colors.border,
                    width: 2,
                  ),
                ),
                child: Icon(
                  isCompleted
                      ? Icons.check_rounded
                      : isRestDay
                          ? Icons.pause_rounded
                          : HiloHabitIcons.resolve(habit.iconKey),
                  size: 18,
                  color: isCompleted
                      ? Colors.white
                      : isRestDay
                          ? colors.shield
                          : colors.textSecondary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habit.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimary,
                        decoration: isRestDay ? TextDecoration.none : null,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _subtitleText(l10n, isRestDay),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: isRestDay ? colors.shield : colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (habit.type == HabitType.quantitative) ...[
                IconButton(
                  tooltip: l10n.subtractOneTooltip,
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    controller.adjustQuantitativeHabit(habit, date, -1);
                  },
                  icon: Icon(
                    Icons.remove_circle_outline_rounded,
                    color: colors.textSecondary,
                  ),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 72),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '${(log?.value ?? 0).toStringAsFixed(0)}/${habit.targetValue.toStringAsFixed(0)}',
                      style: HiloTheme.tabularMetric.copyWith(
                        fontSize: 14,
                        color: isCompleted ? accent : colors.textPrimary,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.addOneTooltip,
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    controller.adjustQuantitativeHabit(habit, date, 1);
                  },
                  icon: Icon(
                    Icons.add_circle_rounded,
                    color: accent,
                  ),
                ),
              ] else ...[
                IconButton(
                  tooltip: l10n.dayOptionsTooltip,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _showQuickOptions(context),
                  icon: Icon(
                    Icons.more_horiz_rounded,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _subtitleText(AppLocalizations l10n, bool isRestDay) {
    if (isRestDay) return l10n.restDaySubtitle;
    if (!isScheduledToday) return l10n.freeDaySubtitle;
    final parts = <String>[
      l10n.streakShort(streak.currentStreak),
      if (habit.schedule is TimesPerWeekSchedule)
        l10n.weeklyProgress(streak.completedThisWeek, streak.weeklyTarget),
      if (habit.unit != null && habit.unit!.isNotEmpty) habit.unit!,
    ];
    return parts.join(' · ');
  }

  void _showQuickOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _QuickDayOptionsSheet(
        habit: habit,
        date: date,
        initialIsRestDay: log?.isRestDay == true,
        initialNote: log?.note ?? '',
      ),
    );
  }
}

class _QuickDayOptionsSheet extends ConsumerStatefulWidget {
  const _QuickDayOptionsSheet({
    required this.habit,
    required this.date,
    required this.initialIsRestDay,
    required this.initialNote,
  });

  final Habit habit;
  final LocalDate date;
  final bool initialIsRestDay;
  final String initialNote;

  @override
  ConsumerState<_QuickDayOptionsSheet> createState() =>
      _QuickDayOptionsSheetState();
}

class _QuickDayOptionsSheetState extends ConsumerState<_QuickDayOptionsSheet> {
  late final TextEditingController _noteController;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.initialNote);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(trackingControllerProvider);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.habit.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.pause_circle_outline_rounded),
              title: Text(
                widget.initialIsRestDay
                    ? l10n.removeRestDay
                    : l10n.markAsRestDay,
              ),
              subtitle: Text(l10n.restDayDescription),
              onTap: _submitting
                  ? null
                  : () async {
                      setState(() => _submitting = true);
                      await controller.toggleRestDay(widget.habit, widget.date);
                      if (context.mounted) Navigator.pop(context);
                    },
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.privateNoteLabel,
                hintText: l10n.privateNoteHint,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _submitting
                  ? null
                  : () async {
                      setState(() => _submitting = true);
                      await controller.updateNote(
                        widget.habit,
                        widget.date,
                        _noteController.text,
                      );
                      if (context.mounted) Navigator.pop(context);
                    },
              child: Text(l10n.saveNote),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyTodayView extends StatelessWidget {
  const _EmptyTodayView({required this.onCreateHabit});

  final VoidCallback onCreateHabit;

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: colors.accentPrimary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.grid_view_rounded,
                  size: 34,
                  color: colors.accentPrimary,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                l10n.emptyTodayTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.emptyTodayBody,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.textSecondary, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onCreateHabit,
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.createFirstHabit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
