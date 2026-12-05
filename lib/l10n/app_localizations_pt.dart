// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Hoje';

  @override
  String get navHeatmap => 'Mapa';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get newHabitTooltip => 'Novo hábito';

  @override
  String get lockedTitle => 'O Hilo está bloqueado';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get biometricReason => 'Desbloqueie o Hilo para acessar seus hábitos';

  @override
  String get biometricUnavailableError =>
      'A autenticação biométrica não está disponível ou foi revogada neste dispositivo.';

  @override
  String todayHeader(String date) {
    return 'Hoje · $date';
  }

  @override
  String get todayLabel => 'Hoje';

  @override
  String get completeLabel => 'Concluído!';

  @override
  String get todayHabitsSection => 'SEUS HÁBITOS DE HOJE';

  @override
  String errorLoadingHabits(String error) {
    return 'Erro ao carregar hábitos: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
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
  String get subtractOneTooltip => 'Subtrair 1';

  @override
  String get addOneTooltip => 'Somar 1';

  @override
  String get dayOptionsTooltip => 'Opções do dia';

  @override
  String get restDaySubtitle => 'Dia de descanso · Sequência protegida';

  @override
  String get freeDaySubtitle => 'Dia livre · Opcional hoje';

  @override
  String streakShort(int count) {
    return 'Sequência ${count}d';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target nesta semana';
  }

  @override
  String get removeRestDay => 'Remover dia de descanso';

  @override
  String get markAsRestDay => 'Marcar como dia de descanso';

  @override
  String get restDayDescription =>
      'Congela sua sequência hoje sem prejudicar sua consistência.';

  @override
  String get privateNoteLabel =>
      'Nota privada do dia (criptografada no dispositivo)';

  @override
  String get privateNoteHint => 'Ex.: Treino leve depois do trabalho...';

  @override
  String get saveNote => 'Salvar nota';

  @override
  String get emptyTodayTitle => 'Comece seu primeiro fio';

  @override
  String get emptyTodayBody =>
      'Crie um hábito diário ou semanal flexível. Cada dia concluído ilumina seu mapa de calor.';

  @override
  String get createFirstHabit => 'Criar meu primeiro hábito';

  @override
  String get heatmapTitle => 'Mapa de Calor';

  @override
  String get range16Weeks => '16s';

  @override
  String get range1Year => '1 ano';

  @override
  String get filterGlobal => 'Global';

  @override
  String get globalHeatmapTitle => 'Seu Fio Global';

  @override
  String get tapDayToEdit => 'Toque em um dia para editar';

  @override
  String get metricConsistency => 'Consistência';

  @override
  String get metricLast30Days => 'Últimos 30 dias';

  @override
  String get metricCurrentStreak => 'Sequência atual';

  @override
  String get metricBestStreak => 'Melhor sequência';

  @override
  String get metricAllTime => 'Histórico';

  @override
  String daysCompact(int count) {
    return '${count}d';
  }

  @override
  String get retroactiveEditHint =>
      'Edição retroativa · Toque para marcar ou desmarcar';

  @override
  String get noActiveHabits => 'Nenhum hábito ativo.';

  @override
  String get removePause => 'Retomar';

  @override
  String get restAction => 'Descanso';

  @override
  String get legendLess => 'Menos';

  @override
  String get legendMore => 'Mais';

  @override
  String get legendShield => 'Escudo';

  @override
  String get weekdayMon => 'S';

  @override
  String get weekdayTue => 'T';

  @override
  String get weekdayWed => 'Q';

  @override
  String get weekdayThu => 'Q';

  @override
  String get weekdayFri => 'S';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'D';

  @override
  String get habitsTitle => 'Hábitos';

  @override
  String get securitySettingsTooltip => 'Segurança e Ajustes';

  @override
  String errorGeneric(String error) {
    return 'Erro: $error';
  }

  @override
  String get noHabitsYet => 'Você ainda não criou nenhum hábito.';

  @override
  String activeSection(int count) {
    return 'ATIVOS ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARQUIVADOS ($count)';
  }

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionRestore => 'Restaurar';

  @override
  String get actionArchive => 'Arquivar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get scheduleEveryDay => 'Todos os dias';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias por semana',
      one: '1 dia por semana',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes por semana',
      one: '1 vez por semana',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Escudos ativos';

  @override
  String get appearanceAndSecurity => 'Aparência e Segurança';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get biometricLockTitle => 'Bloqueio biométrico';

  @override
  String get biometricLockSubtitle =>
      'Exige impressão digital ou rosto ao abrir o Hilo.';

  @override
  String get screenPrivacyTitle => 'Proteção de tela (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Oculta o conteúdo nos apps recentes e bloqueia capturas de tela.';

  @override
  String get widgetPrivacyTitle => 'Modo privado no widget Android';

  @override
  String get widgetPrivacySubtitle =>
      'Oculta os nomes dos hábitos na tela inicial.';

  @override
  String get exportBackupTitle => 'Exportar backup criptografado (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Criptografia local AES-256-GCM com sua senha.';

  @override
  String get importBackupTitle => 'Importar backup criptografado';

  @override
  String get importBackupSubtitle =>
      'Restaura hábitos e histórico a partir do texto .hilo.';

  @override
  String get backupPasswordTitle => 'Senha do backup';

  @override
  String get backupPasswordHint => 'Mínimo de 8 caracteres';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionEncrypt => 'Criptografar';

  @override
  String get backupCopiedSnack =>
      'Backup criptografado AES-256 copiado para a área de transferência.';

  @override
  String get importBackupDialogTitle => 'Importar backup .hilo';

  @override
  String get encryptedContentLabel => 'Conteúdo criptografado (.hilo)';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get actionImport => 'Importar';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos importados com sucesso.',
      one: '1 hábito importado com sucesso.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'Novo hábito';

  @override
  String get editHabitTitle => 'Editar hábito';

  @override
  String get habitNameLabel => 'Nome do hábito';

  @override
  String get habitNameHint => 'Ex.: Ler 20 minutos, Treinar, Meditar';

  @override
  String get habitTypeBinary => 'Sim / Não';

  @override
  String get habitTypeQuantitative => 'Quantidade';

  @override
  String get dailyTargetLabel => 'Meta diária';

  @override
  String get unitLabel => 'Unidade';

  @override
  String get unitHint => 'min, copos, km';

  @override
  String get defaultUnitValue => 'copos';

  @override
  String get flexibleFrequencyLabel => 'Frequência flexível';

  @override
  String get freqDaily => 'Diário';

  @override
  String get freqSpecificDays => 'Dias';

  @override
  String get freqWeekly => 'Semanal';

  @override
  String get colorAndIconLabel => 'Cor e ícone';

  @override
  String get autoShieldsTitle => 'Escudos de graça automáticos';

  @override
  String get autoShieldsSubtitle =>
      'Ganhe 1 escudo a cada 7 dias concluídos para proteger sua sequência.';

  @override
  String get createHabitButton => 'Criar hábito';

  @override
  String get saveChangesButton => 'Salvar alterações';

  @override
  String get invalidTargetError =>
      'Informe um valor numérico válido maior que 0.';

  @override
  String get emptyHabitNameError => 'O nome do hábito não pode ficar vazio.';

  @override
  String get habitNameTooLongError =>
      'O nome deve ter no máximo 60 caracteres.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Hilo';

  @override
  String get navToday => 'Hoje';

  @override
  String get navHeatmap => 'Mapa';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get newHabitTooltip => 'Novo hábito';

  @override
  String get lockedTitle => 'O Hilo está bloqueado';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get biometricReason => 'Desbloqueie o Hilo para acessar seus hábitos';

  @override
  String get biometricUnavailableError =>
      'A autenticação biométrica não está disponível ou foi revogada neste dispositivo.';

  @override
  String todayHeader(String date) {
    return 'Hoje · $date';
  }

  @override
  String get todayLabel => 'Hoje';

  @override
  String get completeLabel => 'Concluído!';

  @override
  String get todayHabitsSection => 'SEUS HÁBITOS DE HOJE';

  @override
  String errorLoadingHabits(String error) {
    return 'Erro ao carregar hábitos: $error';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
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
  String get subtractOneTooltip => 'Subtrair 1';

  @override
  String get addOneTooltip => 'Somar 1';

  @override
  String get dayOptionsTooltip => 'Opções do dia';

  @override
  String get restDaySubtitle => 'Dia de descanso · Sequência protegida';

  @override
  String get freeDaySubtitle => 'Dia livre · Opcional hoje';

  @override
  String streakShort(int count) {
    return 'Sequência ${count}d';
  }

  @override
  String weeklyProgress(int completed, int target) {
    return '$completed/$target nesta semana';
  }

  @override
  String get removeRestDay => 'Remover dia de descanso';

  @override
  String get markAsRestDay => 'Marcar como dia de descanso';

  @override
  String get restDayDescription =>
      'Congela sua sequência hoje sem prejudicar sua consistência.';

  @override
  String get privateNoteLabel =>
      'Nota privada do dia (criptografada no dispositivo)';

  @override
  String get privateNoteHint => 'Ex.: Treino leve depois do trabalho...';

  @override
  String get saveNote => 'Salvar nota';

  @override
  String get emptyTodayTitle => 'Comece seu primeiro fio';

  @override
  String get emptyTodayBody =>
      'Crie um hábito diário ou semanal flexível. Cada dia concluído ilumina seu mapa de calor.';

  @override
  String get createFirstHabit => 'Criar meu primeiro hábito';

  @override
  String get heatmapTitle => 'Mapa de Calor';

  @override
  String get range16Weeks => '16s';

  @override
  String get range1Year => '1 ano';

  @override
  String get filterGlobal => 'Global';

  @override
  String get globalHeatmapTitle => 'Seu Fio Global';

  @override
  String get tapDayToEdit => 'Toque em um dia para editar';

  @override
  String get metricConsistency => 'Consistência';

  @override
  String get metricLast30Days => 'Últimos 30 dias';

  @override
  String get metricCurrentStreak => 'Sequência atual';

  @override
  String get metricBestStreak => 'Melhor sequência';

  @override
  String get metricAllTime => 'Histórico';

  @override
  String daysCompact(int count) {
    return '${count}d';
  }

  @override
  String get retroactiveEditHint =>
      'Edição retroativa · Toque para marcar ou desmarcar';

  @override
  String get noActiveHabits => 'Nenhum hábito ativo.';

  @override
  String get removePause => 'Retomar';

  @override
  String get restAction => 'Descanso';

  @override
  String get legendLess => 'Menos';

  @override
  String get legendMore => 'Mais';

  @override
  String get legendShield => 'Escudo';

  @override
  String get weekdayMon => 'S';

  @override
  String get weekdayTue => 'T';

  @override
  String get weekdayWed => 'Q';

  @override
  String get weekdayThu => 'Q';

  @override
  String get weekdayFri => 'S';

  @override
  String get weekdaySat => 'S';

  @override
  String get weekdaySun => 'D';

  @override
  String get habitsTitle => 'Hábitos';

  @override
  String get securitySettingsTooltip => 'Segurança e Ajustes';

  @override
  String errorGeneric(String error) {
    return 'Erro: $error';
  }

  @override
  String get noHabitsYet => 'Você ainda não criou nenhum hábito.';

  @override
  String activeSection(int count) {
    return 'ATIVOS ($count)';
  }

  @override
  String archivedSection(int count) {
    return 'ARQUIVADOS ($count)';
  }

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionRestore => 'Restaurar';

  @override
  String get actionArchive => 'Arquivar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get scheduleEveryDay => 'Todos os dias';

  @override
  String scheduleDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias por semana',
      one: '1 dia por semana',
    );
    return '$_temp0';
  }

  @override
  String scheduleTimesPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes por semana',
      one: '1 vez por semana',
    );
    return '$_temp0';
  }

  @override
  String get shieldsActiveSuffix => ' · Escudos ativos';

  @override
  String get appearanceAndSecurity => 'Aparência e Segurança';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get biometricLockTitle => 'Bloqueio biométrico';

  @override
  String get biometricLockSubtitle =>
      'Exige impressão digital ou rosto ao abrir o Hilo.';

  @override
  String get screenPrivacyTitle => 'Proteção de tela (FLAG_SECURE)';

  @override
  String get screenPrivacySubtitle =>
      'Oculta o conteúdo nos apps recentes e bloqueia capturas de tela.';

  @override
  String get widgetPrivacyTitle => 'Modo privado no widget Android';

  @override
  String get widgetPrivacySubtitle =>
      'Oculta os nomes dos hábitos na tela inicial.';

  @override
  String get exportBackupTitle => 'Exportar backup criptografado (.hilo)';

  @override
  String get exportBackupSubtitle =>
      'Criptografia local AES-256-GCM com sua senha.';

  @override
  String get importBackupTitle => 'Importar backup criptografado';

  @override
  String get importBackupSubtitle =>
      'Restaura hábitos e histórico a partir do texto .hilo.';

  @override
  String get backupPasswordTitle => 'Senha do backup';

  @override
  String get backupPasswordHint => 'Mínimo de 8 caracteres';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionEncrypt => 'Criptografar';

  @override
  String get backupCopiedSnack =>
      'Backup criptografado AES-256 copiado para a área de transferência.';

  @override
  String get importBackupDialogTitle => 'Importar backup .hilo';

  @override
  String get encryptedContentLabel => 'Conteúdo criptografado (.hilo)';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get actionImport => 'Importar';

  @override
  String importedHabitsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos importados com sucesso.',
      one: '1 hábito importado com sucesso.',
    );
    return '$_temp0';
  }

  @override
  String get newHabitTitle => 'Novo hábito';

  @override
  String get editHabitTitle => 'Editar hábito';

  @override
  String get habitNameLabel => 'Nome do hábito';

  @override
  String get habitNameHint => 'Ex.: Ler 20 minutos, Treinar, Meditar';

  @override
  String get habitTypeBinary => 'Sim / Não';

  @override
  String get habitTypeQuantitative => 'Quantidade';

  @override
  String get dailyTargetLabel => 'Meta diária';

  @override
  String get unitLabel => 'Unidade';

  @override
  String get unitHint => 'min, copos, km';

  @override
  String get defaultUnitValue => 'copos';

  @override
  String get flexibleFrequencyLabel => 'Frequência flexível';

  @override
  String get freqDaily => 'Diário';

  @override
  String get freqSpecificDays => 'Dias';

  @override
  String get freqWeekly => 'Semanal';

  @override
  String get colorAndIconLabel => 'Cor e ícone';

  @override
  String get autoShieldsTitle => 'Escudos de graça automáticos';

  @override
  String get autoShieldsSubtitle =>
      'Ganhe 1 escudo a cada 7 dias concluídos para proteger sua sequência.';

  @override
  String get createHabitButton => 'Criar hábito';

  @override
  String get saveChangesButton => 'Salvar alterações';

  @override
  String get invalidTargetError =>
      'Informe um valor numérico válido maior que 0.';

  @override
  String get emptyHabitNameError => 'O nome do hábito não pode ficar vazio.';

  @override
  String get habitNameTooLongError =>
      'O nome deve ter no máximo 60 caracteres.';
}
