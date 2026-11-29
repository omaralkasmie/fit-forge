import 'dart:convert';

import '../models/exercise.dart';

class ExerciseJsonMapper {
  static String encode(Exercise exercise) {
    return jsonEncode({
      'id': exercise.id,
      'name': exercise.name,
      'muscleGroup': exercise.muscleGroup,
      'description': exercise.description,
      'difficulty': exercise.difficulty,
      'equipment': exercise.equipment,
      'targetMuscles': exercise.targetMuscles,
      'instructions': exercise.instructions,
      'commonMistakes': exercise.commonMistakes,
      'nameEn': exercise.nameEn,
      'muscleGroupEn': exercise.muscleGroupEn,
      'descriptionEn': exercise.descriptionEn,
      'difficultyEn': exercise.difficultyEn,
      'equipmentEn': exercise.equipmentEn,
      'targetMusclesEn': exercise.targetMusclesEn,
      'instructionsEn': exercise.instructionsEn,
      'commonMistakesEn': exercise.commonMistakesEn,
      'image': exercise.image,
      'suggestedSets': exercise.suggestedSets,
      'suggestedReps': exercise.suggestedReps,
      'isCustom': exercise.isCustom,
      'secondaryMuscles': exercise.secondaryMuscles,
      'secondaryMusclesEn': exercise.secondaryMusclesEn,
      'category': exercise.category,
      'mechanic': exercise.mechanic,
      'force': exercise.force,
      'images': exercise.images,
      'source': exercise.source,
      'equipmentIds': exercise.equipmentIds,
      'difficultyId': exercise.difficultyId,
    });
  }

  static Exercise decode(String data) {
    final json = jsonDecode(data) as Map<String, dynamic>;

    List<String> readList(String key) {
      final value = json[key];

      if (value == null) return [];

      return List<String>.from(value as List);
    }

    List<String>? readNullableList(String key) {
      if (json[key] == null) return null;
      return readList(key);
    }

    return Exercise(
      id: json['id'] as String,
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String,
      description: json['description'] as String,
      difficulty: json['difficulty'] as String,
      equipment: json['equipment'] as String,
      targetMuscles: readList('targetMuscles'),
      instructions: readList('instructions'),
      commonMistakes: readList('commonMistakes'),
      nameEn: json['nameEn'] as String?,
      muscleGroupEn: json['muscleGroupEn'] as String?,
      descriptionEn: json['descriptionEn'] as String?,
      difficultyEn: json['difficultyEn'] as String?,
      equipmentEn: json['equipmentEn'] as String?,
      targetMusclesEn: readNullableList('targetMusclesEn'),
      instructionsEn: readNullableList('instructionsEn'),
      commonMistakesEn: readNullableList('commonMistakesEn'),
      image: json['image'] as String,
      suggestedSets: json['suggestedSets'] as int,
      suggestedReps: json['suggestedReps'] as int,
      isCustom: json['isCustom'] as bool? ?? false,
      secondaryMuscles: readList('secondaryMuscles'),
      secondaryMusclesEn: readNullableList('secondaryMusclesEn'),
      category: json['category'] as String?,
      mechanic: json['mechanic'] as String?,
      force: json['force'] as String?,
      images: readList('images'),
      source: json['source'] as String? ?? 'local',
      equipmentIds: readList('equipmentIds'),
      difficultyId: json['difficultyId'] as String?,
    );
  }
}
