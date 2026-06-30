class MeasurementsModel {
  final String bust;
  final String waist;
  final String hip;
  final String length;
  final String sleeve;
  final String shoulder;
  final String notes;

  const MeasurementsModel({
    this.bust = '',
    this.waist = '',
    this.hip = '',
    this.length = '',
    this.sleeve = '',
    this.shoulder = '',
    this.notes = '',
  });

  factory MeasurementsModel.fromMap(Map<String, dynamic> m) =>
      MeasurementsModel(
        bust: m['bust'] ?? '',
        waist: m['waist'] ?? '',
        hip: m['hip'] ?? '',
        length: m['length'] ?? '',
        sleeve: m['sleeve'] ?? '',
        shoulder: m['shoulder'] ?? '',
        notes: m['notes'] ?? '',
      );

  Map<String, dynamic> toMap() => {
    'bust': bust,
    'waist': waist,
    'hip': hip,
    'length': length,
    'sleeve': sleeve,
    'shoulder': shoulder,
    'notes': notes,
  };
}