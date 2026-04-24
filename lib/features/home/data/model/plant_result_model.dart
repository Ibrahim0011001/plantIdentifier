/*class PlantResultModel {
  final String name;
  final bool poisonous;
  final double confidence;
  final String category;
  final List<String> safety;
  final String imageUrl;
   final String userId;
  final Map<String, double>? location; // 👈 الجديد

  PlantResultModel({
       required this.userId,
    required this.name,
    required this.poisonous,
    required this.confidence,
    required this.category,
    required this.safety,
    required this.imageUrl,
    this.location,
  });

  PlantResultModel copyWith({
    Map<String, double>? location,
  }) {
    return PlantResultModel(
      userId: userId,
      name: name,
      poisonous: poisonous,
      confidence: confidence,
      category: category,
      safety: safety,
      imageUrl: imageUrl,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "poisonous": poisonous,
      "confidence": confidence,
      "category": category,
      "safety": safety,
      "imageUrl": imageUrl,
      "location": location, 
       'userId': userId,// 👈 مهم عشان Firestore
    };
  }
 factory PlantResultModel.fromMap(Map<String, dynamic> map) {
  return PlantResultModel(
    userId: map['userId'] ?? '', 
    name: map['name'],
    poisonous: map['poisonous'],
    confidence: map['confidence'],
    category: map['category'],
    safety: List<String>.from(map['safety'] ?? []),
    imageUrl: map['imageUrl'],
  );
}
}*/
// lib/features/home/data/model/plant_user_model.dart
class PlantResultModel {
  final String userId;
  final String name;
  final bool poisonous;
  final double confidence;
  final String category;
  final List<String> safety;
  final String imageUrl;
  final Map<String, double>? location;

  PlantResultModel({
    required this.userId,
    required this.name,
    required this.poisonous,
    required this.confidence,
    required this.category,
    required this.safety,
    required this.imageUrl,
    this.location,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "name": name,
      "poisonous": poisonous,
      "confidence": confidence,
      "category": category,
      "safety": safety,
      "imageUrl": imageUrl,
      "location": location,
    };
  }

  factory PlantResultModel.fromMap(Map<String, dynamic> map) {
    return PlantResultModel(
      userId: map['userId'] ?? '',
      name: map['name'] ?? 'Unknown Plant',
      poisonous: map['poisonous'] ?? false,
      confidence: (map['confidence'] as num).toDouble(),
      category: map['category'] ?? 'AI identified',
      safety: List<String>.from(map['safety'] ?? []),
      imageUrl: map['imageUrl'] ?? '',
      location: map['location'] != null ? Map<String, double>.from(map['location']) : null,
    );
  }

  PlantResultModel copyWith({Map<String, double>? location}) {
    return PlantResultModel(
      userId: userId,
      name: name,
      poisonous: poisonous,
      confidence: confidence,
      category: category,
      safety: safety,
      imageUrl: imageUrl,
      location: location ?? this.location,
    );
  }
}