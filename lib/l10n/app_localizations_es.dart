// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Hoy';

  @override
  String get navHeatmap => 'Mapa';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get newHabitTooltip => 'Nuevo hábito';

  @override
  String get lockedTitle => 'Hilo está bloqueado';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get biometricReason => 'Desbloquea Hilo para acceder a tus hábitos';

  @override
  String get biometricUnavailableError =>
      'La autenticación biométrica no está disponible o fue revocada en este dispositivo.';

  @override
  String todayHeader(String date) {
    return 'Hoy · $date';
  }

  @override
  String get todayLabel => 'Hoy';

  @override
  String get completeLabel => '¡Completo!';

  @override
  String get todayHabitsSection => 'TUS HÁBITOS DE HOY';

  @override
  String errorLoadingHabits(String error) {
    return 'Error al cargar hábitos: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String shieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escudos',
      one: '1 escudo',
    );
    return '$_temp0';
  }

  @override
  String get subtractOneTooltip => 'Restar 1';

  @override
  String get addOneTooltip => 'Sumar 1';

  @override
  String get dayOptionsTooltip => 'Opciones del día';

  @override
  String get restDaySubtitle => 'Día de descanso · Racha protegida';

  @override
  String get freeDaySubtitle => 'Día libre · Opcional hoy';

  @override
  String streakShort(int count) {
    return 'Racha ${count}d';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target esta semana';
  }

  @override
  String get removeRestDay => 'Quitar día de descanso';

  @override
  String get markAsRestDay => 'Marcar como día de descanso';

  @override
  String get restDayDescription =>
      'Congela tu racha hoy sin penalizar tu consistencia.';

  @override
  String get privateNoteLabel =>
      'Nota privada del día (cifrada en tu dispositivo)';

  @override
  String get privateNoteHint => 'Ej. Entrené suave después del trabajo...';

  @override
  String get saveNote => 'Guardar nota';

  @override
  String get emptyTodayTitle => 'Empieza tu primer hilo';

  @override
  String get emptyTodayBody =>
      'Crea un hábito diario o semanal flexible. Cada día completado iluminará tu mapa de calor.';

  @override
  String get createFirstHabit => 'Crear mi primer hábito';

  @override
  String get heatmapTitle => 'Mapa de Calor';

  @override
  String get range16Weeks => '16s';

  @override
  String get range1Year => '1 año';

  @override
  String get filterGlobal => 'Global';

  @override
  String get globalHeatmapTitle => 'Tu Hilo Global';

  @override
  String get tapDayToEdit => 'Toca un día para editar';

  @override
  String get metricConsistency => 'Consistencia';

  @override
  String get metricLast30Days => 'Últimos 30 días';

  @override
  String get metricCurrentStreak => 'Racha actual';

  @override
  String get metricBestStreak => 'Mejor racha';

  @override
  String get metricAllTime => 'Histórico';

  @override
  String daysCompact(int count) {
    return '${count}d';
  }

  @override
  String get retroactiveEditHint =>
      'Edición retroactiva · Toca para marcar o desmarcar';

  @override
  String get noActiveHabits => 'No hay hábitos activos.';

  @override
  String get removePause => 'Quitar pausa';

  @override
  String get restAction => 'Descanso';

  @override
  String get legendLess => 'Menos';

  @override
  String get legendMore => 'Más';

  @override
  String get legendShield => 'Escudo';

  @override
  String get weekdayMon => 'L';

  @override
  String get weekdayTue => 'M';

  @override
  String get weekdayWed => 'X';

  @override
  String get weekdayThu => 'J';

  @override
  String get weekdayFri => 'V';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'D';

  @override
  String get habitsTitle => 'Hábitos';

  @override
  String get securitySettingsTooltip => 'Seguridad y Ajustes';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get noHabitsYet => 'Aún no has creado hábitos.';

  @override
  String activeSection(int count) {
    return 'ACTIVOS ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARCHIVADOS ($count)';
  }

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionRestore => 'Restaurar';

  @override
  String get actionArchive => 'Archivar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get scheduleEveryDay => 'Todos los días';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días por semana',
      one: '1 día por semana',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces por semana',
      one: '1 vez por semana',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Escudos activos';

  @override
  String get appearanceAndSecurity => 'Apariencia y Seguridad';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get biometricLockTitle => 'Bloqueo biométrico';

  @override
  String get biometricLockSubtitle => 'Solicita huella o rostro al abrir Hilo.';

  @override
  String get screenPrivacyTitle => 'Protección de pantalla (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Oculta el contenido en apps recientes y bloquea capturas.';

  @override
  String get widgetPrivacyTitle => 'Modo privado en el widget Android';

  @override
  String get widgetPrivacySubtitle =>
      'Oculta los nombres de hábitos en la pantalla de inicio.';

  @override
  String get exportBackupTitle => 'Exportar respaldo cifrado (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Cifrado local AES-256-GCM con tu contraseña.';

  @override
  String get importBackupTitle => 'Importar respaldo cifrado';

  @override
  String get importBackupSubtitle =>
      'Restaura hábitos e historial desde texto .hilo.';

  @override
  String get backupPasswordTitle => 'Contraseña del respaldo';

  @override
  String get backupPasswordHint => 'Mínimo 8 caracteres';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionEncrypt => 'Cifrar';

  @override
  String get backupCopiedSnack =>
      'Respaldo cifrado AES-256 copiado al portapapeles.';

  @override
  String get importBackupDialogTitle => 'Importar respaldo .hilo';

  @override
  String get encryptedContentLabel => 'Contenido cifrado (.hilo)';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get actionImport => 'Importar';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count hábitos correctamente.',
      one: 'Se importó 1 hábito correctamente.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'Nuevo hábito';

  @override
  String get editHabitTitle => 'Editar hábito';

  @override
  String get habitNameLabel => 'Nombre del hábito';

  @override
  String get habitNameHint => 'Ej. Leer 20 minutos, Entrenar, Meditar';

  @override
  String get habitTypeBinary => 'Sí / No';

  @override
  String get habitTypeQuantitative => 'Cantidad';

  @override
  String get dailyTargetLabel => 'Meta diaria';

  @override
  String get unitLabel => 'Unidad';

  @override
  String get unitHint => 'min, vasos, km';

  @override
  String get defaultUnitValue => 'vasos';

  @override
  String get flexibleFrequencyLabel => 'Frecuencia flexible';

  @override
  String get freqDaily => 'Diario';

  @override
  String get freqSpecificDays => 'Días';

  @override
  String get freqWeekly => 'Semanal';

  @override
  String get colorAndIconLabel => 'Color e ícono';

  @override
  String get autoShieldsTitle => 'Escudos de gracia automáticos';

  @override
  String get autoShieldsSubtitle =>
      'Gana 1 escudo cada 7 días completados para proteger tu racha.';

  @override
  String get createHabitButton => 'Crear hábito';

  @override
  String get saveChangesButton => 'Guardar cambios';

  @override
  String get invalidTargetError =>
      'Ingresa una meta numérica válida mayor que 0.';

  @override
  String get emptyHabitNameError =>
      'El nombre del hábito no puede estar vacío.';

  @override
  String get habitNameTooLongError =>
      'El nombre no debe superar los 60 caracteres.';
}
