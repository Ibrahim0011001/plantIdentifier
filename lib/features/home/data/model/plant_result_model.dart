class PlantResultModel {
  final String userId;
  final String name;
  final bool poisonous;
  final double toxicPercent;
  final double nonToxicPercent;
  final double confidence;
  final String plantStatus;
  final String advice;
  final String imageUrl;
  final Map<String, dynamic>? location;
  PlantResultModel({
    required this.userId,
    required this.name,
    required this.poisonous,
    required this.toxicPercent,
    required this.nonToxicPercent,
    required this.confidence,
    required this.plantStatus,
    required this.advice,
    required this.imageUrl,
    this.location,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "name": name,
      "is_poisonous": poisonous,
      "toxic_percent": toxicPercent,
      "Non-toxic_percent": nonToxicPercent,
      "confidence_percent": confidence,
      "plant_status": plantStatus,
      "advice": advice,
      "imageUrl": imageUrl,
      "location": location,
    };
  }

  factory PlantResultModel.fromMap(Map<String, dynamic> map) {
    return PlantResultModel(
      userId: map['userId'] ?? '',
      name: map['name'] ?? 'Unknown Plant',
      poisonous: map['is_poisonous'] ?? false,
      toxicPercent: (map['toxic_percent'] as num?)?.toDouble() ?? 
                    (map['toxicPercent'] as num?)?.toDouble() ?? 0.0,
      nonToxicPercent: (map['Non-toxic_percent'] as num?)?.toDouble() ??
                       (map['nonToxicPercent'] as num?)?.toDouble() ?? 0.0,
      confidence: (map['confidence_percent'] as num?)?.toDouble() ??
                  (map['confidence'] as num?)?.toDouble() ?? 0.0,
      plantStatus: map['plant_status'] ?? 'Unknown',
      advice: map['advice'] ?? 'Stay away and call emergency if touched.',
      imageUrl: map['imageUrl'] ?? '',
        location: map['location'] != null 
          ? Map<String, dynamic>.from(map['location'])  // ✅ تغيير إلى dynamic
          : null,
    );
  }

  PlantResultModel copyWith({
    String? userId,
    String? name,
    bool? poisonous,
    double? toxicPercent,
    double? nonToxicPercent,
    double? confidence,
    String? plantStatus,
    String? advice,
    String? imageUrl,
      Map<String, dynamic>? location
  }) {
    return PlantResultModel(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      poisonous: poisonous ?? this.poisonous,
      toxicPercent: toxicPercent ?? this.toxicPercent,
      nonToxicPercent: nonToxicPercent ?? this.nonToxicPercent,
      confidence: confidence ?? this.confidence,
      plantStatus: plantStatus ?? this.plantStatus,
      advice: advice ?? this.advice,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
    );
  }
}