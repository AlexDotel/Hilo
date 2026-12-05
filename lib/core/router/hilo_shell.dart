import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hilo/core/di/providers.dart';
import 'package:hilo/core/security/biometric_guard.dart';
import 'package:hilo/features/habits/presentation/habit_editor_sheet.dart';
import 'package:hilo/features/habits/presentation/habits_screen.dart';
import 'package:hilo/features/tracking/presentation/heatmap_screen.dart';
import 'package:hilo/features/tracking/presentation/today_screen.dart';
import 'package:hilo/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class HiloShell extends ConsumerStatefulWidget {
  const HiloShell({super.key, this.requireBiometricOnStart = false});

  final bool requireBiometricOnStart;

  @override
  ConsumerState<HiloShell> createState() => _HiloShellState();
}

class _HiloShellState extends ConsumerState<HiloShell>
    with WidgetsBindingObserver, RestorationMixin {
  final RestorableInt _currentIndex = RestorableInt(0);
  late bool _locked;
  bool _authenticating = false;
  String? _biometricError;

  @override
  String get restorationId => 'hilo_shell';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_currentIndex, 'tab_index');
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _locked = widget.requireBiometricOnStart;
    if (_locked) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _currentIndex.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (!_authenticating) {
        _checkAndLockOnBackground();
      }
    } else if (state == AppLifecycleState.resumed) {
      ref.read(currentDateProvider.notifier).refresh();
      if (_locked && !_authenticating) {
        _unlock();
      }
    }
  }

  Future<void> _checkAndLockOnBackground() async {
    final enabled =
        await ref.read(secureKeyStoreProvider).isBiometricLockEnabled();
    if (mounted && enabled && !_locked) {
      setState(() {
        _locked = true;
        _biometricError = null;
      });
    }
  }

  Future<void> _unlock() async {
    if (_authenticating || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final reason = l10n?.biometricReason ?? 'Unlock Hilo to access your habits';
    _authenticating = true;
    try {
      final outcome = await ref
          .read(biometricGuardProvider)
          .authenticate(localizedReason: reason);
      if (!mounted) return;
      switch (outcome) {
        case BiometricAuthOutcome.authenticated:
          setState(() {
            _locked = false;
            _biometricError = null;
          });
        case BiometricAuthOutcome.unavailable:
          // Device biometrics were disabled/revoked while app was locked.
          // Disable lock preference so user is not permanently locked out.
          await ref.read(secureKeyStoreProvider).setBiometricLockEnabled(false);
          if (!mounted) return;
          setState(() {
            _locked = false;
            _biometricError = null;
          });
          final msg = l10n?.biometricUnavailableError;
          if (msg != null) {
            ScaffoldMessenger.maybeOf(context)?.showSnackBar(
              SnackBar(content: Text(msg)),
            );
          }
        case BiometricAuthOutcome.cancelled:
          setState(() => _biometricError = null);
      }
    } finally {
      _authenticating = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_locked) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline_rounded, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    l10n.lockedTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (_biometricError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _biometricError!,
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _unlock,
                    icon: const Icon(Icons.fingerprint_rounded),
                    label: Text(l10n.unlockButton),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex.value,
        children: [
          TodayScreen(
            onCreateHabit: () => showHabitEditorSheet(context),
          ),
          const HeatmapScreen(),
          const HabitsScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.newHabitTooltip,
        onPressed: () => showHabitEditorSheet(context),
        child: const Icon(Icons.add_rounded),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex.value,
        onDestinationSelected: (i) => setState(() => _currentIndex.value = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today_rounded),
            label: l10n.navToday,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view_rounded),
            label: l10n.navHeatmap,
          ),
          NavigationDestination(
            icon: const Icon(Icons.tune_outlined),
            selectedIcon: const Icon(Icons.tune_rounded),
            label: l10n.navHabits,
          ),
        ],
      ),
    );
  }
}
