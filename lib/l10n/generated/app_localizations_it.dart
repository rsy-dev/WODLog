// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'WODLog';

  @override
  String get todayWorkout => 'Allenamento di oggi';

  @override
  String workoutDate(String date) {
    return '$date';
  }

  @override
  String get noRecords => 'Nessun allenamento registrato oggi';

  @override
  String get emptyTodayHelp =>
      'Crea una sessione per registrare l\'allenamento di oggi.';

  @override
  String get startWorkout => 'Inizia allenamento';

  @override
  String get workoutLog => 'Diario di allenamento';

  @override
  String get loadWorkoutError => 'Impossibile caricare gli allenamenti.';

  @override
  String get loadBlocksError => 'Impossibile caricare i blocchi.';

  @override
  String get addStrengthBlock => 'Aggiungi blocco forza';

  @override
  String get addBlockTitle => 'Aggiungi blocco di allenamento';

  @override
  String get blockName => 'Nome del blocco';

  @override
  String get strength => 'Forza';

  @override
  String get add => 'Aggiungi';

  @override
  String get cancel => 'Annulla';

  @override
  String get addExercise => 'Esercizio';

  @override
  String get exerciseName => 'Nome dell\'esercizio';

  @override
  String get exerciseHint => 'Squat con bilanciere';

  @override
  String get emptyBlockHelp => 'Aggiungi un esercizio a questo blocco.';

  @override
  String get loadExercisesError => 'Impossibile caricare gli esercizi.';

  @override
  String get addSet => 'Aggiungi serie';

  @override
  String get emptyExerciseHelp =>
      'Aggiungi una serie per registrare l\'allenamento.';

  @override
  String get loadSetsError => 'Impossibile caricare le serie.';

  @override
  String setWeight(String unit) {
    return 'Peso ($unit)';
  }

  @override
  String get reps => 'Ripetizioni';

  @override
  String get save => 'Salva';

  @override
  String setLabel(String number) {
    return 'Serie $number';
  }

  @override
  String setSummary(String setLabel, String weight, String reps) {
    return '$setLabel  $weight × $reps ripetizioni';
  }

  @override
  String get invalidSet =>
      'Inserisci un peso valido e un numero intero di ripetizioni maggiore di zero.';

  @override
  String get bodyweight => 'Peso corporeo';

  @override
  String get emptyBlocks =>
      'Non ci sono ancora blocchi.\nAggiungi un blocco forza per iniziare.';

  @override
  String get history => 'Cronologia';

  @override
  String get emptyHistory => 'Nessun allenamento registrato.';

  @override
  String get editSession => 'Modifica sessione';

  @override
  String get sessionTitle => 'Titolo della sessione';

  @override
  String get sessionNotes => 'Note (facoltative)';

  @override
  String get deleteSession => 'Elimina sessione';

  @override
  String get confirmDeleteSession =>
      'Eliminare questa sessione e tutti i suoi allenamenti? L’azione non può essere annullata.';

  @override
  String get wodSectionTitle => 'WODs';

  @override
  String get addWodBlock => 'Add WOD';

  @override
  String get wodName => 'WOD name';

  @override
  String get addWodResult => 'Add result';

  @override
  String get editWodResult => 'Edit result';

  @override
  String get wodResultType => 'Result type';

  @override
  String get wodScore => 'Score or result';

  @override
  String get wodNotes => 'Result notes';

  @override
  String get emptyWodBlocks => 'No WODs yet. Add one to log a result.';

  @override
  String get emptyWodResult => 'No result recorded.';

  @override
  String get resultForTime => 'For time';

  @override
  String get resultAmrap => 'AMRAP';

  @override
  String get resultEmom => 'EMOM';

  @override
  String get resultRoundsReps => 'Rounds + reps';

  @override
  String get resultLoad => 'Load';

  @override
  String get resultOther => 'Other';

  @override
  String get editSet => 'Modifica serie';

  @override
  String get deleteSet => 'Elimina serie';

  @override
  String get confirmDeleteSet => 'Eliminare questa serie?';

  @override
  String get editBlock => 'Modifica blocco';

  @override
  String get deleteBlock => 'Elimina blocco';

  @override
  String get confirmDeleteBlock =>
      'Eliminare questo blocco e tutti i suoi esercizi e set? L’operazione non può essere annullata.';

  @override
  String get editExercise => 'Modifica esercizio';

  @override
  String get deleteExercise => 'Elimina esercizio';

  @override
  String get confirmDeleteExercise =>
      'Eliminare questo esercizio e tutti i suoi set? L’operazione non può essere annullata.';

  @override
  String get progress => 'Progressi';

  @override
  String get todaySummary => 'Riepilogo di oggi';

  @override
  String get trainingOverview => 'Riepilogo allenamento';

  @override
  String get sessionsLabel => 'sessioni';

  @override
  String get setsLabel => 'serie';

  @override
  String movementCount(int count) {
    return '$count movimenti';
  }

  @override
  String get movementsLabel => 'movimenti';

  @override
  String setCount(String count) {
    return '$count serie';
  }

  @override
  String get weightedVolume => 'Volume con carico';

  @override
  String get volumeUnit => 'kg·ripetizioni';

  @override
  String get bestLoadChange => 'Variazione del carico massimo';

  @override
  String get volumeChange => 'Variazione del volume';

  @override
  String get repChange => 'Variazione delle ripetizioni';

  @override
  String get noProgressYet =>
      'Ripeti un esercizio per confrontare i tuoi progressi.';

  @override
  String get previousWorkout => 'Precedente';

  @override
  String get lastWorkout => 'Ultimo';

  @override
  String get chooseDate => 'Scegli la data dell’allenamento';

  @override
  String get allMovements => 'Tutti';

  @override
  String get customExercise => 'Aggiungi esercizio personalizzato';

  @override
  String get noMovementsFound => 'Nessun movimento trovato';

  @override
  String get noChange => 'Nessuna variazione';

  @override
  String get searchMovements => 'Cerca movimenti';

  @override
  String get benchmarkWorkouts => 'WOD benchmark';

  @override
  String get movementTypes => 'Gruppi di movimenti';

  @override
  String get last7Days => 'Ultimi 7 giorni';

  @override
  String get previous7Days => '7 giorni precedenti';

  @override
  String get categoryBarbell => 'Bilanciere';

  @override
  String get categoryGymnastics => 'Ginnastica';

  @override
  String get categoryDumbbellKettlebell => 'Manubrio/kettlebell';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryBodyweight => 'Peso corporeo';

  @override
  String get categoryOtherEquipment => 'Altre attrezzature';

  @override
  String get settings => 'Impostazioni';

  @override
  String get weightUnit => 'Unità di peso';

  @override
  String get weightUnitError => 'Impossibile salvare l’unità di peso.';

  @override
  String get categoryBenchmarkWod => 'WOD di riferimento';

  @override
  String get noRecentMovementRecords =>
      'Nessun movimento registrato negli ultimi 14 giorni.';

  @override
  String get todayTab => 'Today';

  @override
  String get recordWod => 'Log a WOD';

  @override
  String get languageSetting => 'Language';

  @override
  String get deviceLanguage => 'Device language';

  @override
  String get weeklyGoal => 'Weekly goal';

  @override
  String weightConversionDirection(String source, String target) {
    return '$source to $target';
  }

  @override
  String get weightCalculator => 'Weight converter';

  @override
  String get movementLibrary => 'Movement library';

  @override
  String get glossary => 'Glossary';

  @override
  String get lastSevenDays => 'Last 7 days';

  @override
  String get pastWods => 'Past WODs';

  @override
  String get strengthSessions => 'Strength sessions';

  @override
  String get chooseBenchmark => 'Choose a benchmark';

  @override
  String get searchWorkouts => 'Search workouts';

  @override
  String get noMatchingWorkouts => 'No matching workouts';

  @override
  String get settingsSaveError => 'Could not save the setting. Try again.';

  @override
  String get openSession => 'Open session';

  @override
  String get reviewWodText => 'Review WOD text';

  @override
  String get wodSourceText => 'Workout text';

  @override
  String get unreadWodLines => 'Lines to review';

  @override
  String get wodPrescription => 'Prescription';

  @override
  String get closeSheet => 'Close';

  @override
  String get glossaryAmrap =>
      'Complete as many rounds or reps as possible in the time limit.';

  @override
  String get glossaryEmom =>
      'Start the prescribed work at the start of each minute.';

  @override
  String get glossaryForTime =>
      'Record completion time or completed reps at the cap.';

  @override
  String get glossaryRx => 'Perform the workout as prescribed.';

  @override
  String get glossaryScaled => 'Adjust the load, movement, or volume.';

  @override
  String get wodSaveError => 'Could not save the WOD result. Try again.';

  @override
  String get applyWodSource => 'Apply to notes';

  @override
  String get statsTab => 'Stats';

  @override
  String get wodFinished => 'Finished';

  @override
  String get wodCapped => 'Time cap';

  @override
  String get wodStopped => 'Stopped';

  @override
  String get wodEnding => 'Finish status';

  @override
  String get wodFinishTime => 'Finish time (min:sec)';

  @override
  String get wodCompletedReps => 'Reps completed at the cap';

  @override
  String get wodCompletedRounds => 'Completed rounds';

  @override
  String get wodCompletedIntervals => 'Completed intervals';

  @override
  String get wodExtraReps => 'Extra reps';

  @override
  String get wodEnterNewScore => 'Enter a new score';

  @override
  String get wodInvalidScore => 'Enter a valid result for this workout type.';

  @override
  String get wodPersonalRecords => 'WOD PR';

  @override
  String get wodNoComparableRecords =>
      'No WOD results with confirmed comparison conditions.';

  @override
  String get wodCurrentBest => 'Current best';

  @override
  String get wodRecordImprovements => 'Record improvements';

  @override
  String get wodScoreHistory => 'Score history';

  @override
  String get strengthPersonalRecords => 'Strength records';

  @override
  String get strengthEstimatedOneRepMax => 'Estimated 1RM';

  @override
  String get strengthRecordMethod =>
      'Actual: successful sets at each rep count. Estimated: Epley (2–10 reps).';

  @override
  String get strengthDailyBest => 'Heaviest weight by date';

  @override
  String get wodRecentRecords => 'Recent WODs';

  @override
  String get wodViewAll => 'View all';

  @override
  String get wodRecordAgain => 'Record again';

  @override
  String get wodNewPersonalRecord => 'New personal record';

  @override
  String get wodWorkoutStandard => 'Workout standard';

  @override
  String get wodUnconfirmedStandard => 'Unconfirmed';

  @override
  String get wodCustomStandard => 'Custom';

  @override
  String get wodMissingTimeCap => 'Enter the time cap for a capped result.';

  @override
  String get wodTimeCapSeconds => 'Time cap (seconds)';

  @override
  String get wodTotalRounds => 'Total rounds';

  @override
  String get wodDurationSeconds => 'Workout duration (seconds)';

  @override
  String get wodTotalIntervals => 'Total intervals';

  @override
  String get wodIntervalLengthSeconds => 'Interval length (seconds)';

  @override
  String get wodIntervals => 'Intervals';

  @override
  String get wodTiebreak => 'Tiebreak (min:sec)';

  @override
  String get wodUnreadLinesConfirmed =>
      'I reviewed the unread lines and corrected the prescription';

  @override
  String get wodMovementQuantities => 'Quantities by segment (/ separated)';

  @override
  String get wodMovementEquipment => 'Equipment';

  @override
  String get wodMovementStandard => 'Target height and movement standard';

  @override
  String get wodMoveUp => 'Move up';

  @override
  String get wodMoveDown => 'Move down';

  @override
  String get wodDeleteRecord => 'Delete WOD';

  @override
  String get glossaryWodMetcon =>
      'Workout of the day / metabolic conditioning.';

  @override
  String get glossaryRft => 'Time to complete the prescribed rounds.';

  @override
  String get glossaryE2Mom => 'Start the prescribed work every two minutes.';

  @override
  String get glossaryIntervals => 'Repeat prescribed work and rest intervals.';

  @override
  String get glossaryTabata =>
      'Repeat 20 seconds of work and 10 seconds of rest.';

  @override
  String get glossaryMaxLoadReps =>
      'Heaviest successful load / maximum repetitions.';

  @override
  String get glossaryDistanceCalories =>
      'Distance or calorie score recorded by the equipment.';

  @override
  String get glossaryFoundations =>
      'A prescription for athletes building foundational skills.';

  @override
  String get glossaryTimeCap => 'The prescribed workout time limit.';

  @override
  String get glossaryTiebreak =>
      'The elapsed time at a specified checkpoint used to break a tie.';

  @override
  String get glossaryChipper =>
      'Complete a series of movements in order, once each.';

  @override
  String get glossaryCoupletTriplet =>
      'A workout combining two / three movements.';

  @override
  String get glossaryLadder =>
      'Repetitions or load change in steps across sets.';

  @override
  String get glossaryBuyInCashOut =>
      'Prescribed work before / after the main workout.';

  @override
  String get glossaryUnbroken => 'Complete a set without a break.';

  @override
  String get glossaryNoRep =>
      'A repetition that does not meet the movement standard.';

  @override
  String get glossaryPr =>
      'A personal record under comparable workout conditions.';

  @override
  String get todayWodTitle => 'Today\'s WOD';

  @override
  String get homeBenchmarks => 'Benchmarks';

  @override
  String get homeRepeatWod => 'Repeat a WOD';

  @override
  String get homeWodPr => 'WOD PR';

  @override
  String get recordsTab => 'Log';

  @override
  String get settingsEyebrow => 'Preferences';

  @override
  String get weightUnitDescription =>
      'Applies to workout loads, logs and stats.';

  @override
  String get resources => 'Resources';

  @override
  String get adAgeTitle => 'Age range';

  @override
  String get adAgeDescription =>
      'Choose your age range. You can use all workout features without answering. Your choice stays on this device for this app session; we do not ask for your date of birth.';

  @override
  String get adAgeUnder18 => 'Under 18';

  @override
  String get adAgeAdult => '18 or older';

  @override
  String get adAgeDeclined => 'Prefer not to say';

  @override
  String get adAgeRecorded => 'Age range recorded for this session.';

  @override
  String get adPrivacyOptions => 'Ad privacy choices';

  @override
  String get adPrivacyRetry => 'Retry privacy check';

  @override
  String get adPrivacyFailure =>
      'The privacy check could not finish. Ads remain off.';

  @override
  String get adStopSession => 'Stop ads for this session';
}
