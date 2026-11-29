import 'course_day.dart';

enum CourseStatus { draft, active, completed }

class TrainingCourse {
  final String id;
  final String name;
  final int durationDays;
  final CourseStatus status;

  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;

  final List<CourseDay> days;

  const TrainingCourse({
    required this.id,
    required this.name,
    required this.durationDays,
    this.status = CourseStatus.draft,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.days = const [],
  });

  bool get isDraft => status == CourseStatus.draft;

  bool get isActive => status == CourseStatus.active;

  bool get isCompleted => status == CourseStatus.completed;
}
