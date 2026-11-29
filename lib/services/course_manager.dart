import 'package:flutter/foundation.dart';

import '../models/training_course.dart';
import '../repositories/course_repository.dart';

class CourseManager extends ChangeNotifier {
  final CourseRepository repository;

  CourseManager(this.repository);

  List<TrainingCourse> _courses = [];

  List<TrainingCourse> get courses => List.unmodifiable(_courses);

  List<TrainingCourse> get draftCourses =>
      List.unmodifiable(_courses.where((course) => course.isDraft));

  List<TrainingCourse> get completedCourses =>
      List.unmodifiable(_courses.where((course) => course.isCompleted));

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadCourses() async {
    _isLoading = true;
    notifyListeners();

    try {
      _courses = await repository.getAllCourses();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  TrainingCourse? _activeCourse;

  TrainingCourse? get activeCourse => _activeCourse;

  Future<void> loadActiveCourse() async {
    _activeCourse = await repository.getActiveCourse();
    notifyListeners();
  }

  Future<void> saveCourse(TrainingCourse course) async {
    await repository.saveCourse(course);

    await loadCourses();
  }

  Future<void> startCourse(String courseId) async {
    await repository.activateCourse(courseId);

    await loadCourses();
    await loadActiveCourse();
  }

  Future<void> finishCourse(String courseId) async {
    await repository.completeCourse(courseId);

    await loadCourses();
    await loadActiveCourse();
  }

  Future<void> deleteDraft(String courseId) async {
    await repository.deleteDraftCourse(courseId);

    await loadCourses();
  }

  Future<void> checkCourseExpiration() async {
    final course = await repository.getActiveCourse();

    if (course == null) {
      _activeCourse = null;
      notifyListeners();
      return;
    }

    final completed = await repository.completeCourseIfExpired(course.id);

    if (completed) {
      await loadCourses();
    }

    await loadActiveCourse();
  }
}
