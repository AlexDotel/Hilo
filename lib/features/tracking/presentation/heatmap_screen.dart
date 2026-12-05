import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/l10n/supported_locales.dart';
import 'package:hilo/core/theme/hilo_theme.dart';
import 'package:hilo/features/habits/domain/habit.dart';
import 'package:hilo/features/tracking/domain/habit_log.dart';
import 'package:hilo/features/tracking/domain/heatmap_builder.dart';
import 'package:hilo/features/tracking/presentation/widgets/heatmap_grid.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class HeatmapScreen extends ConsumerStatefulWidget {
  const HeatmapScreen({super.key});

  @override
  ConsumerState<HeatmapScreen> createState() => _HeatmapScreenState();
}

class _HeatmapScreenState extends ConsumerState<HeatmapScreen>
    with RestorationMixin {
  final RestorableStringN _selectedHabitId = RestorableStringN(null);
  final RestorableInt _weeks = RestorableInt(16);

  @override
  String get restorationId => 'heatmap_screen';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_selectedHabitId, 'selected_habit_id');
    registerForRestoration(_weeks, 'weeks_range');
  }

  @override
  void dispose() {
    _selectedHabitId.dispose();
    _weeks.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final today = ref.watch(currentDateProvider);
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final logs = ref.watch(yearLogsProvider).asData?.value ?? const [];
    final streakEngine = ref.watch(streakEngineProvider);
    final heatmapBuilder = ref.watch(heatmapBuilderProvider);

    final selectedHabit = _selectedHabitId.value == null
        ? null
        : habits.where((h) => h.id == _selectedHabitId.value).firstOrNull;

    final streakSummary = selectedHabit == null
        ? streakEngine.evaluateGlobal(
            activeHabits: habits,
            logs: logs,
            today: today,
          )
        : streakEngine.evaluateHabit(
            habit: selectedHabit,
            logs: logs,
            today: today,
          );

    final cells = heatmapBuilder.buildGrid(
      activeHabits: habits,
      logs: logs,
      today: today,
      weeks: _weeks.value,
      filterHabit: selectedHabit,
      shieldDates: streakSummary.autoShieldDates,
    );

    final accentColor = selectedHabit != null
        ? HiloHabitPalette.fromHex(selectedHabit.colorHex)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.heatmapTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 180),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  style: ButtonStyle(
                    visualDensity: VisualDensity.compact,
                    side: WidgetStatePropertyAll(
                      BorderSide(color: colors.border),
                    ),
                  ),
                  segments: [
                    ButtonSegment(value: 16, label: Text(l10n.range16Weeks)),
                    ButtonSegment(value: 52, label: Text(l10n.range1Year)),
                  ],
                  selected: {_weeks.value},
                  onSelectionChanged: (v) =>
                      setState(() => _weeks.value = v.first),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChip(
                      label: Text(l10n.filterGlobal),
                      selected: selectedHabit == null,
                      onSelected: (_) =>
                          setState(() => _selectedHabitId.value = null),
                    ),
                    const SizedBox(width: 8),
                    ...habits.map((h) {
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: FilterChip(
                          label: Text(h.name),
                          selected: selectedHabit?.id == h.id,
                          onSelected: (_) =>
                              setState(() => _selectedHabitId.value = h.id),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            selectedHabit?.name ?? l10n.globalHeatmapTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            l10n.tapDayToEdit,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      HeatmapGrid(
                        cells: cells,
                        weeks: _weeks.value,
                        accentColor: accentColor,
                        onCellTap: (cell) => _openDayInspector(
                          context: context,
                          cell: cell,
                          habits:
                              selectedHabit != null ? [selectedHabit] : habits,
                          logs: logs,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _HeatmapLegend(accentColor: accentColor),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final textScale = MediaQuery.textScalerOf(context).scale(1.0);
                  final useCompactWrap =
                      constraints.maxWidth < 360 || textScale >= 1.75;
                  final cards = [
                    _MetricCard(
                      label: l10n.metricConsistency,
                      value: '${streakSummary.consistency30Days}%',
                      caption: l10n.metricLast30Days,
                    ),
                    _MetricCard(
                      label: l10n.metricCurrentStreak,
                      value: l10n.daysCompact(streakSummary.currentStreak),
                      caption:
                          l10n.shieldsCount(streakSummary.availableShields),
                    ),
                    _MetricCard(
                      label: l10n.metricBestStreak,
                      value: l10n.daysCompact(streakSummary.bestStreak),
                      caption: l10n.metricAllTime,
                    ),
                  ];

                  if (useCompactWrap) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        cards[0],
                        const SizedBox(height: 8),
                        cards[1],
                        const SizedBox(height: 8),
                        cards[2],
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: cards[0]),
                      const SizedBox(width: 10),
                      Expanded(child: cards[1]),
                      const SizedBox(width: 10),
                      Expanded(child: cards[2]),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDayInspector({
    required BuildContext context,
    required HeatmapCell cell,
    required List<Habit> habits,
    required List<HabitLog> logs,
  }) {
    final locale = Localizations.localeOf(context);
    final intlLocale = HiloLocales.intlLocaleName(locale);
    String rawLabel;
    try {
      rawLabel = DateFormat.yMMMMEEEEd(intlLocale).format(cell.date.toUtcDateTime());
    } catch (_) {
      rawLabel = DateFormat.yMMMMEEEEd('en').format(cell.date.toUtcDateTime());
    }
    final dayLabel = rawLabel.isEmpty
        ? cell.date.toIsoString()
        : () {
            final firstChar = String.fromCharCode(rawLabel.runes.first);
            return '${firstChar.toUpperCase()}${rawLabel.substring(firstChar.length)}';
          }();

    final controller = ref.read(trackingControllerProvider);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return Consumer(
          builder: (context, innerRef, _) {
            final l10n = AppLocalizations.of(context)!;
            final liveLogs =
                innerRef.watch(yearLogsProvider).asData?.value ?? logs;
            final dayLogs = {
              for (final l in liveLogs)
                if (l.date == cell.date) l.habitId: l,
            };

            return SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.75,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dayLabel,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.retroactiveEditHint,
                        style: TextStyle(
                          fontSize: 13,
                          color: context.hiloColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (habits.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(l10n.noActiveHabits),
                        )
                      else
                        ...habits.map((habit) {
                          final log = dayLogs[habit.id];
                          final done = log?.isCompleted == true;
                          final rest = log?.isRestDay == true;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              done
                                  ? Icons.check_circle_rounded
                                  : rest
                                      ? Icons.pause_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                              color: done
                                  ? HiloHabitPalette.fromHex(habit.colorHex)
                                  : rest
                                      ? context.hiloColors.shield
                                      : context.hiloColors.textSecondary,
                            ),
                            title: Text(habit.name),
                            subtitle:
                                log?.note != null ? Text(log!.note!) : null,
                            trailing: TextButton(
                              onPressed: () =>
                                  controller.toggleRestDay(habit, cell.date),
                              child: Text(
                                rest ? l10n.removePause : l10n.restAction,
                              ),
                            ),
                            onTap: () {
                              if (habit.type == HabitType.binary) {
                                controller.toggleBinaryHabit(habit, cell.date);
                              } else {
                                controller.adjustQuantitativeHabit(
                                  habit,
                                  cell.date,
                                  done ? -habit.targetValue : habit.targetValue,
                                );
                              }
                            },
                          );
                        }),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _HeatmapLegend extends StatelessWidget {
  const _HeatmapLegend({this.accentColor});

  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final ramp = accentColor != null
        ? colors.rampForAccent(accentColor!)
        : colors.heatmapLevels;

    return Wrap(
      spacing: 12,
      runSpacing: 6,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.legendLess,
              style: TextStyle(fontSize: 11, color: colors.textSecondary),
            ),
            const SizedBox(width: 6),
            ...ramp.map(
              (c) => Container(
                width: 12,
                height: 12,
                margin: const EdgeInsetsDirectional.only(end: 4),
                decoration: BoxDecoration(
                  color: c,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(width: 2),
            Text(
              l10n.legendMore,
              style: TextStyle(fontSize: 11, color: colors.textSecondary),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: colors.shield,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              l10n.legendShield,
              style: TextStyle(fontSize: 11, color: colors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.caption,
  });

  final String label;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: colors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                style: HiloTheme.tabularMetric.copyWith(
                  fontSize: 22,
                  color: colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              caption,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
