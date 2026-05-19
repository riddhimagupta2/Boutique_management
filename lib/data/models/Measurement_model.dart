class MeasurementModel {
  final String bust;
  final String waist;
  final String hip;
  final String length;
  final String sleeveLength;
  final String shoulder;
  final String notes;

  const MeasurementModel({
    this.bust = '',
    this.waist = '',
    this.hip = '',
    this.length = '',
    this.sleeveLength = '',
    this.shoulder = '',
    this.notes = '',
  });

  factory MeasurementModel.fromMap(Map<String, dynamic> m) => MeasurementModel(
    bust: m['bust'] ?? '',
    waist: m['waist'] ?? '',
    hip: m['hip'] ?? '',
    length: m['length'] ?? '',
    sleeveLength: m['sleeveLength'] ?? '',
    shoulder: m['shoulder'] ?? '',
    notes: m['notes'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'bust': bust,
    'waist': waist,
    'hip': hip,
    'length': length,
    'sleeveLength': sleeveLength,
    'shoulder': shoulder,
    'notes': notes,
  };
}
