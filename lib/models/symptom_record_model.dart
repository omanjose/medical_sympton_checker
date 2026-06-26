import 'diagnosis_model.dart';

class SymptomRecordModel {
  final int? id;
  final int userId;
  final List<String> symptoms;
  final List<DiagnosisResultModel> results;
  final String riskLevel;
  final String userNotes;
  final DateTime timestamp;

  SymptomRecordModel({
    this.id,
    required this.userId,
    required this.symptoms,
    required this.results,
    required this.riskLevel,
    this.userNotes = '',
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'symptoms': symptoms.join('|'),
      'results': results.map((r) => r.toMap()).toList().toString(),
      'risk_level': riskLevel,
      'user_notes': userNotes,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory SymptomRecordModel.fromMap(Map<String, dynamic> map) {
    return SymptomRecordModel(
      id: map['id'],
      userId: map['user_id'],
      symptoms: (map['symptoms'] as String).split('|'),
      results: [],
      riskLevel: map['risk_level'],
      userNotes: map['user_notes'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}