import 'course_exercise.dart';

class CourseDay {
  final String id;
  final int dayOrder;
  final String name;
  final bool isRestDay;
  final List<CourseExercise> exercises;

  const CourseDay({
    required this.id,
    required this.dayOrder,
    required this.name,
    this.isRestDay = false,
    this.exercises = const [],
  });
}
