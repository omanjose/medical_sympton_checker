class DiagnosisResultModel {
  final String conditionName;
  final double confidence;
  final String urgency;
  final String description;
  final String recommendedAction;

  DiagnosisResultModel({
    required this.conditionName,
    required this.confidence,
    required this.urgency,
    required this.description,
    required this.recommendedAction,
  });

  Map<String, dynamic> toMap() {
    return {
      'condition_name': conditionName,
      'confidence': confidence,
      'urgency': urgency,
      'description': description,
      'recommended_action': recommendedAction,
    };
  }

  factory DiagnosisResultModel.fromMap(Map<String, dynamic> map) {
    return DiagnosisResultModel(
      conditionName: map['condition_name'],
      confidence: map['confidence'],
      urgency: map['urgency'],
      description: map['description'],
      recommendedAction: map['recommended_action'],
    );
  }
}
