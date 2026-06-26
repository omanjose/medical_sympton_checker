class SymptomModel {
  final int? id;
  final String name;
  final String category;
  final String description;
  final List<String> relatedTerms;
  final String bodySystem;

  SymptomModel({
    this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.relatedTerms,
    required this.bodySystem,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'related_terms': relatedTerms.join(','),
      'body_system': bodySystem,
    };
  }

  factory SymptomModel.fromMap(Map<String, dynamic> map) {
    return SymptomModel(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      description: map['description'],
      relatedTerms: (map['related_terms'] as String).split(','),
      bodySystem: map['body_system'],
    );
  }
}