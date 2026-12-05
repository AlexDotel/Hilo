import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/theme/hilo_theme.dart';
import 'package:hilo/features/habits/domain/habit.dart';
import 'package:hilo/features/habits/presentation/habit_icons.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showHabitEditorSheet(
  BuildContext context, {
  Habit? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _HabitEditorSheet(existing: existing),
  );
}

class _HabitEditorSheet extends ConsumerStatefulWidget {
  const _HabitEditorSheet({this.existing});

  final Habit? existing;

  @override
  ConsumerState<_HabitEditorSheet> createState() => _HabitEditorSheetState();
}

class _HabitEditorSheetState extends ConsumerState<_HabitEditorSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _targetController;
  late final TextEditingController _unitController;

  late HabitType _type;
  late ScheduleType _scheduleType;
  late Set<int> _selectedWeekdays;
  late int _timesPerWeek;
  late String _iconKey;
  late String _colorHex;
  late bool _allowShields;
  bool _unitInitialized = false;
  String? _errorText;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final h = widget.existing;
    _nameController = TextEditingController(text: h?.name ?? '');
    _targetController = TextEditingController(
      text: h != null && h.type == HabitType.quantitative
          ? h.targetValue.toStringAsFixed(0)
          : '8',
    );
    _unitController = TextEditingController(text: h?.unit ?? '');
    _unitInitialized = h?.unit != null;

    _type = h?.type ?? HabitType.binary;
    _iconKey = h?.iconKey ?? 'check';
    _colorHex = h?.colorHex ?? HiloHabitPalette.hexColors.first;
    _allowShields = h?.allowShields ?? true;

    final sched = h?.schedule ?? const DailySchedule();
    _scheduleType = sched.type;
    _selectedWeekdays = switch (sched) {
      SpecificDaysSchedule(:final weekdays) => Set<int>.from(weekdays),
      _ => {1, 3, 5},
    };
    _timesPerWeek = switch (sched) {
      TimesPerWeekSchedule(:final timesPerWeek) => timesPerWeek,
      _ => 3,
    };
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_unitInitialized) {
      _unitController.text = AppLocalizations.of(context)!.defaultUnitValue;
      _unitInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hiloColors;
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final dayChips = [
      (1, l10n.weekdayMon),
      (2, l10n.weekdayTue),
      (3, l10n.weekdayWed),
      (4, l10n.weekdayThu),
      (5, l10n.weekdayFri),
      (6, l10n.weekdaySat),
      (7, l10n.weekdaySun),
    ];

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.existing == null
                    ? l10n.newHabitTitle
                    : l10n.editHabitTitle,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.sentences,
                maxLength: 60,
                decoration: InputDecoration(
                  labelText: l10n.habitNameLabel,
                  hintText: l10n.habitNameHint,
                  errorText: _errorText,
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<HabitType>(
                segments: [
                  ButtonSegment(
                    value: HabitType.binary,
                    label: Text(
                      l10n.habitTypeBinary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    icon: const Icon(Icons.check_circle_outline_rounded),
                  ),
                  ButtonSegment(
                    value: HabitType.quantitative,
                    label: Text(
                      l10n.habitTypeQuantitative,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    icon: const Icon(Icons.pin_outlined),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (v) => setState(() => _type = v.first),
              ),
              if (_type == HabitType.quantitative) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _targetController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.dailyTargetLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _unitController,
                        decoration: InputDecoration(
                          labelText: l10n.unitLabel,
                          hintText: l10n.unitHint,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              Text(
                l10n.flexibleFrequencyLabel,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              SegmentedButton<ScheduleType>(
                segments: [
                  ButtonSegment(
                    value: ScheduleType.daily,
                    label: Text(
                      l10n.freqDaily,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment(
                    value: ScheduleType.specificDays,
                    label: Text(
                      l10n.freqSpecificDays,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment(
                    value: ScheduleType.timesPerWeek,
                    label: Text(
                      l10n.freqWeekly,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                selected: {_scheduleType},
                onSelectionChanged: (v) =>
                    setState(() => _scheduleType = v.first),
              ),
              if (_scheduleType == ScheduleType.specificDays) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: dayChips.map((entry) {
                    final selected = _selectedWeekdays.contains(entry.$1);
                    return FilterChip(
                      label: Text(entry.$2),
                      selected: selected,
                      onSelected: (val) {
                        setState(() {
                          if (val) {
                            _selectedWeekdays.add(entry.$1);
                          } else if (_selectedWeekdays.length > 1) {
                            _selectedWeekdays.remove(entry.$1);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ],
              if (_scheduleType == ScheduleType.timesPerWeek) ...[
                const SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.scheduleTimesPerWeek(_timesPerWeek),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Slider(
                      value: _timesPerWeek.toDouble(),
                      min: 1,
                      max: 7,
                      divisions: 6,
                      label: '$_timesPerWeek',
                      onChanged: (v) =>
                          setState(() => _timesPerWeek = v.round()),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 14),
              Text(
                l10n.colorAndIconLabel,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: HiloHabitPalette.hexColors.map((hex) {
                  final c = HiloHabitPalette.fromHex(hex);
                  final selected = hex == _colorHex;
                  return GestureDetector(
                    onTap: () => setState(() => _colorHex = hex),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(color: colors.textPrimary, width: 2.5)
                            : null,
                      ),
                      child: selected
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: HiloHabitIcons.registry.entries.map((entry) {
                  final selected = entry.key == _iconKey;
                  final accent = HiloHabitPalette.fromHex(_colorHex);
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => setState(() => _iconKey = entry.key),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: selected
                            ? accent.withValues(alpha: 0.16)
                            : colors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: selected ? accent : colors.border,
                        ),
                      ),
                      child: Icon(
                        entry.value,
                        size: 20,
                        color: selected ? accent : colors.textSecondary,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _allowShields,
                onChanged: (v) => setState(() => _allowShields = v),
                title: Text(l10n.autoShieldsTitle),
                subtitle: Text(l10n.autoShieldsSubtitle),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(
                  widget.existing == null
                      ? l10n.createHabitButton
                      : l10n.saveChangesButton,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context)!;
    final trimmedName = _nameController.text.trim();
    if (trimmedName.isEmpty) {
      setState(() => _errorText = l10n.emptyHabitNameError);
      return;
    }
    if (trimmedName.length > 60) {
      setState(() => _errorText = l10n.habitNameTooLongError);
      return;
    }

    double target = 1.0;
    if (_type == HabitType.quantitative) {
      final normalized = _targetController.text.trim().replaceAll(',', '.');
      final parsed = double.tryParse(normalized);
      if (parsed == null || !parsed.isFinite || parsed <= 0 || parsed > 10000) {
        setState(() => _errorText = l10n.invalidTargetError);
        return;
      }
      target = parsed;
    }

    setState(() {
      _saving = true;
      _errorText = null;
    });

    final schedule = switch (_scheduleType) {
      ScheduleType.daily => const DailySchedule(),
      ScheduleType.specificDays => SpecificDaysSchedule(_selectedWeekdays),
      ScheduleType.timesPerWeek => TimesPerWeekSchedule(_timesPerWeek),
    };

    final res = await ref.read(trackingControllerProvider).saveHabit(
          existingId: widget.existing?.id,
          name: trimmedName,
          iconKey: _iconKey,
          colorHex: _colorHex,
          type: _type,
          targetValue: target,
          unit: _unitController.text,
          schedule: schedule,
          allowShields: _allowShields,
          sortOrder: widget.existing?.sortOrder ?? 0,
          isArchived: widget.existing?.isArchived ?? false,
          createdAt: widget.existing?.createdAt,
        );

    if (!mounted) return;
    res.when(
      success: (_) => Navigator.pop(context),
      failure: (err) => setState(() {
        _saving = false;
        _errorText = err.message;
      }),
    );
  }
}
