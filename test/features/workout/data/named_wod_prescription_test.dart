import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wodlog/core/database/app_database.dart';
import 'package:wodlog/features/workout/data/named_wod_catalog.dart';
import 'package:wodlog/features/workout/data/wod_prescription.dart';
import 'package:wodlog/features/workout/data/wod_repository.dart';

void main() {
  test('bundled examples use original IDs and editable prescriptions', () {
    expect(
      NamedWodCatalog.templates.map((template) => template.draft.sourceVersion),
      ['step_and_press@1', 'short_row_circuit@1'],
    );
    for (final template in NamedWodCatalog.templates) {
      final draft = NamedWodCatalog.draftFor(template.name);
      expect(draft.title, template.name);
      expect(draft.sourceCollection, 'WODLog examples');
      expect(draft.movements, isNotEmpty);
      expect(draft.version, WodVersion.unknown);
    }
    expect(NamedWodCatalog.draftFor('Fran').movements, isEmpty);
  });

  test(
    'repeating a persisted benchmark copies only its prescription',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      await database
          .into(database.workoutSessions)
          .insert(
            WorkoutSessionsCompanion.insert(
              id: 'session',
              workoutDate: '2026-11-19',
              createdAt: 1,
              updatedAt: 1,
            ),
          );
      const original = WodPrescription(
        title: 'Fran',
        sourceVersion: 'fran@1',
        structure: WodStructure.forTime,
        scoreKind: WodScoreKind.time,
        rawText: 'User-provided workout text',
        movements: [
          WodMovementPrescription(name: 'Thruster', quantities: [21, 15, 9]),
        ],
      );
      final repository = WodRepository(database);
      await repository.saveConfirmed(
        attemptId: 'first',
        sessionId: 'session',
        sortOrder: 0,
        prescription: original,
        score: const WodAttemptScore(
          outcome: WodOutcome.completed,
          elapsedMs: 300000,
        ),
      );

      final record = (await repository.getRecord('first'))!;
      final draft = NamedWodCatalog.repeatDraft(record.prescription);
      expect(draft.toJson(), original.toJson());
      expect(
        identical(draft.movements.first, record.prescription.movements.first),
        isFalse,
      );
      expect(draft.toJson().keys, isNot(contains('attemptId')));
      expect(draft.toJson().keys, isNot(contains('score')));
      expect(await repository.searchRecords('Fran'), hasLength(1));
      expect(
        (await repository.getRecord('first'))!.prescription.toJson(),
        original.toJson(),
      );
      expect((await repository.getRecord('first'))!.result?.durationMs, 300000);
    },
  );
}
