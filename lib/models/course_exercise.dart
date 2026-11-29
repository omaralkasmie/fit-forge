import 'course_exercise_set.dart';

class CourseExercise {
  final String exerciseId;

  // نسخة بيانات التمرين وقت إضافته إلى الكورس.
  final String exerciseData;

  final int exerciseOrder;
  final List<CourseExerciseSet> sets;

  const CourseExercise({
    required this.exerciseId,
    required this.exerciseData,
    required this.exerciseOrder,
    required this.sets,
  });
}
