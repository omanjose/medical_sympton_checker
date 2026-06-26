class ConditionModel {
  final int? id;
  final String name;
  final String description;
  final List<String> commonSymptoms;
  final String severity;
  final String recommendedAction;
  final String additionalInfo;

  ConditionModel({
    this.id,
    required this.name,
    required this.description,
    required this.commonSymptoms,
    required this.severity,
    required this.recommendedAction,
    required this.additionalInfo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'common_symptoms': commonSymptoms.join(','),
      'severity': severity,
      'recommended_action': recommendedAction,
      'additional_info': additionalInfo,
    };
  }

  factory ConditionModel.fromMap(Map<String, dynamic> map) {
    return ConditionModel(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      commonSymptoms: (map['common_symptoms'] as String).split(','),
      severity: map['severity'],
      recommendedAction: map['recommended_action'],
      additionalInfo: map['additional_info'],
    );
  }
}