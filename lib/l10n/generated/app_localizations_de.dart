// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'WODLog';

  @override
  String get todayWorkout => 'Heutiges Training';

  @override
  String workoutDate(String date) {
    return '$date';
  }

  @override
  String get noRecords => 'Für heute ist kein Training erfasst';

  @override
  String get emptyTodayHelp =>
      'Erstelle eine Einheit, um dein Training zu erfassen.';

  @override
  String get startWorkout => 'Training starten';

  @override
  String get workoutLog => 'Trainingsprotokoll';

  @override
  String get loadWorkoutError => 'Trainingsdaten konnten nicht geladen werden.';

  @override
  String get loadBlocksError => 'Trainingsblöcke konnten nicht geladen werden.';

  @override
  String get addStrengthBlock => 'Kraftblock hinzufügen';

  @override
  String get addBlockTitle => 'Trainingsblock hinzufügen';

  @override
  String get blockName => 'Name des Blocks';

  @override
  String get strength => 'Kraft';

  @override
  String get add => 'Hinzufügen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get addExercise => 'Übung';

  @override
  String get exerciseName => 'Name der Übung';

  @override
  String get exerciseHint => 'Kniebeuge';

  @override
  String get emptyBlockHelp => 'Füge diesem Block eine Übung hinzu.';

  @override
  String get loadExercisesError => 'Übungen konnten nicht geladen werden.';

  @override
  String get addSet => 'Satz hinzufügen';

  @override
  String get emptyExerciseHelp =>
      'Füge einen Satz hinzu, um dein Training zu erfassen.';

  @override
  String get loadSetsError => 'Sätze konnten nicht geladen werden.';

  @override
  String setWeight(String unit) {
    return 'Gewicht ($unit)';
  }

  @override
  String get reps => 'Wiederholungen';

  @override
  String get save => 'Speichern';

  @override
  String setLabel(String number) {
    return 'Satz $number';
  }

  @override
  String setSummary(String setLabel, String weight, String reps) {
    return '$setLabel  $weight × $reps Wiederholungen';
  }

  @override
  String get invalidSet =>
      'Gib ein gültiges Gewicht und eine ganze Wiederholungszahl größer als null ein.';

  @override
  String get bodyweight => 'Körpergewicht';

  @override
  String get emptyBlocks =>
      'Noch keine Trainingsblöcke.\nFüge einen Kraftblock hinzu, um zu beginnen.';

  @override
  String get history => 'Verlauf';

  @override
  String get emptyHistory => 'Noch keine Trainings erfasst.';

  @override
  String get editSession => 'Einheit bearbeiten';

  @override
  String get sessionTitle => 'Titel der Einheit';

  @override
  String get sessionNotes => 'Notizen (optional)';

  @override
  String get deleteSession => 'Einheit löschen';

  @override
  String get confirmDeleteSession =>
      'Diese Einheit und alle Trainingsdaten löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get wodSectionTitle => 'WODs';

  @override
  String get addWodBlock => 'WOD hinzufügen';

  @override
  String get wodName => 'WOD-Name';

  @override
  String get addWodResult => 'Ergebnis hinzufügen';

  @override
  String get editWodResult => 'Ergebnis bearbeiten';

  @override
  String get wodResultType => 'Ergebnistyp';

  @override
  String get wodScore => 'Punktzahl oder Ergebnis';

  @override
  String get wodNotes => 'Ergebnisnotizen';

  @override
  String get emptyWodBlocks =>
      'Noch keine WODs. Füge eines hinzu, um ein Ergebnis einzutragen.';

  @override
  String get emptyWodResult => 'Noch kein Ergebnis erfasst.';

  @override
  String get resultForTime => 'Auf Zeit';

  @override
  String get resultAmrap => 'AMRAP';

  @override
  String get resultEmom => 'EMOM';

  @override
  String get resultRoundsReps => 'Runden + Wiederholungen';

  @override
  String get resultLoad => 'Last';

  @override
  String get resultOther => 'Sonstiges';

  @override
  String get editSet => 'Satz bearbeiten';

  @override
  String get deleteSet => 'Satz löschen';

  @override
  String get confirmDeleteSet => 'Diesen Satz löschen?';

  @override
  String get editBlock => 'Block bearbeiten';

  @override
  String get deleteBlock => 'Block löschen';

  @override
  String get confirmDeleteBlock =>
      'Diesen Block sowie alle Übungen und Sätze löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get editExercise => 'Übung bearbeiten';

  @override
  String get deleteExercise => 'Übung löschen';

  @override
  String get confirmDeleteExercise =>
      'Diese Übung und alle Sätze löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get progress => 'Fortschritt';

  @override
  String get todaySummary => 'Heutige Übersicht';

  @override
  String get trainingOverview => 'Trainingsübersicht';

  @override
  String get sessionsLabel => 'Einheiten';

  @override
  String get setsLabel => 'Sätze';

  @override
  String movementCount(int count) {
    return '$count Bewegungen';
  }

  @override
  String get movementsLabel => 'Bewegungen';

  @override
  String setCount(String count) {
    return '$count Sätze';
  }

  @override
  String get weightedVolume => 'Gewichtetes Volumen';

  @override
  String get volumeUnit => 'kg·Wiederholungen';

  @override
  String get bestLoadChange => 'Änderung der Bestlast';

  @override
  String get volumeChange => 'Volumenänderung';

  @override
  String get repChange => 'Wiederholungsänderung';

  @override
  String get noProgressYet =>
      'Wiederhole eine Übung, um deine Entwicklung zu vergleichen.';

  @override
  String get previousWorkout => 'Vorheriges';

  @override
  String get lastWorkout => 'Zuletzt';

  @override
  String get chooseDate => 'Trainingsdatum wählen';

  @override
  String get allMovements => 'Alle';

  @override
  String get customExercise => 'Eigene Übung hinzufügen';

  @override
  String get noMovementsFound => 'Keine Bewegungen gefunden';

  @override
  String get noChange => 'Keine Änderung';

  @override
  String get searchMovements => 'Bewegungen suchen';

  @override
  String get benchmarkWorkouts => 'Benchmark-WODs';

  @override
  String get movementTypes => 'Bewegungsgruppen';

  @override
  String get last7Days => 'Letzte 7 Tage';

  @override
  String get previous7Days => 'Vorherige 7 Tage';

  @override
  String get categoryBarbell => 'Langhantel';

  @override
  String get categoryGymnastics => 'Gymnastik';

  @override
  String get categoryDumbbellKettlebell => 'Kurzhantel/Kettlebell';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryBodyweight => 'Körpergewicht';

  @override
  String get categoryOtherEquipment => 'Sonstige Geräte';

  @override
  String get settings => 'Einstellungen';

  @override
  String get weightUnit => 'Gewichtseinheit';

  @override
  String get weightUnitError =>
      'Die Gewichtseinheit konnte nicht gespeichert werden.';

  @override
  String get categoryBenchmarkWod => 'Benchmark-WODs';

  @override
  String get noRecentMovementRecords =>
      'Keine Bewegungsdaten für die letzten 14 Tage.';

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
