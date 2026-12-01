import 'wod_prescription.dart';

class NamedWodMovement {
  const NamedWodMovement(this.name, this.prescription);

  final String name;
  final String prescription;
}

class NamedWodTemplate {
  const NamedWodTemplate({
    required this.name,
    required this.format,
    required this.prescription,
    required this.movements,
    required this.draft,
  });

  final String name;
  final String format;
  final String prescription;
  final List<NamedWodMovement> movements;
  final WodPrescription draft;
}

abstract final class NamedWodCatalog {
  // Original, editable examples. Historical prescriptions live in workout
  // snapshots and are not reconstructed from the bundled library.
  static const templates = <NamedWodTemplate>[
    NamedWodTemplate(
      name: 'Step and Press',
      format: 'For time',
      prescription: '4 rounds',
      movements: [
        NamedWodMovement('Box Step-up', '8 reps per round'),
        NamedWodMovement('Push-up', '6 reps per round'),
      ],
      draft: WodPrescription(
        title: 'Step and Press',
        sourceCollection: 'WODLog examples',
        sourceVersion: 'step_and_press@1',
        structure: WodStructure.forTime,
        scoreKind: WodScoreKind.time,
        rounds: 4,
        movements: [
          WodMovementPrescription(name: 'Box Step-up', quantities: [8]),
          WodMovementPrescription(
            name: 'Push-up',
            movementId: 'push_up',
            quantities: [6],
          ),
        ],
      ),
    ),
    NamedWodTemplate(
      name: 'Short Row Circuit',
      format: 'AMRAP',
      prescription: '8 minutes',
      movements: [
        NamedWodMovement('Row', '150 m per round'),
        NamedWodMovement('Air Squat', '9 reps per round'),
      ],
      draft: WodPrescription(
        title: 'Short Row Circuit',
        sourceCollection: 'WODLog examples',
        sourceVersion: 'short_row_circuit@1',
        structure: WodStructure.amrap,
        scoreKind: WodScoreKind.roundsAndReps,
        durationSeconds: 480,
        movements: [
          WodMovementPrescription(
            name: 'Row',
            movementId: 'row',
            quantities: [150],
            unit: WodQuantityUnit.meters,
          ),
          WodMovementPrescription(
            name: 'Air Squat',
            movementId: 'air_squat',
            quantities: [9],
          ),
        ],
      ),
    ),
  ];

  static WodPrescription draftFor(String title) {
    for (final template in templates) {
      if (template.name == title) return template.draft;
    }
    return WodPrescription(title: title);
  }

  /// Copies only the snapshot. A new attempt ID and score are chosen at save.
  static WodPrescription repeatDraft(WodPrescription previous) =>
      WodPrescription.fromJson(previous.toJson());
}
