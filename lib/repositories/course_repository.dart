import 'package:drift/drift.dart';

import '../data/local/app_database.dart' as db;
import '../models/training_course.dart';
import '../models/course_day.dart';
import '../models/course_exercise.dart';
import '../models/course_exercise_set.dart';

class CourseRepository {
  final db.AppDatabase database;

  CourseRepository(this.database);

  // التحقق من صحة بيانات الكورس.
  bool _isValidCourse(TrainingCourse course) {
    if (course.id.trim().isEmpty) return false;
    if (course.name.trim().isEmpty) return false;
    if (course.durationDays <= 0) return false;
    if (course.days.isEmpty) return false;

    if (course.status == CourseStatus.active && course.startedAt == null) {
      return false;
    }

    final dayOrders = <int>{};
    final dayIds = <String>{};

    for (final day in course.days) {
      if (day.id.trim().isEmpty) return false;
      if (day.dayOrder <= 0) return false;

      if (!dayOrders.add(day.dayOrder)) return false;
      if (!dayIds.add(day.id)) return false;

      if (day.isRestDay && day.exercises.isNotEmpty) {
        return false;
      }

      final exerciseOrders = <int>{};
      final exerciseIds = <String>{};

      for (final exercise in day.exercises) {
        if (exercise.exerciseId.trim().isEmpty) return false;
        if (exercise.exerciseData.trim().isEmpty) return false;
        if (exercise.exerciseOrder <= 0) return false;

        if (!exerciseOrders.add(exercise.exerciseOrder)) {
          return false;
        }

        if (!exerciseIds.add(exercise.exerciseId)) {
          return false;
        }

        if (exercise.sets.isEmpty) return false;

        final setNumbers = <int>{};

        for (final set in exercise.sets) {
          if (set.setNumber <= 0) return false;
          if (!setNumbers.add(set.setNumber)) return false;
          if (set.targetReps <= 0) return false;

          if (!set.targetWeight.isFinite || set.targetWeight < 0) {
            return false;
          }
        }
      }
    }

    return true;
  }

  // حفظ كورس جديد أو تحديث كورس موجود.
  Future<void> saveCourse(TrainingCourse course) async {
    if (!_isValidCourse(course)) {
      throw ArgumentError('Invalid training course data.');
    }

    await database.transaction(() async {
      final existingCourse = await (database.select(
        database.trainingCourses,
      )..where((table) => table.id.equals(course.id))).getSingleOrNull();

      if (existingCourse != null &&
          existingCourse.status != CourseStatus.draft.name) {
        throw StateError('Only draft courses can be updated.');
      }

      // حذف النسخة القديمة إن وجدت.

      // حفظ بيانات الكورس.
      await database
          .into(database.trainingCourses)
          .insert(
            db.TrainingCoursesCompanion.insert(
              id: course.id,
              name: course.name,
              durationDays: course.durationDays,
              status: Value(course.status.name),
              createdAt: course.createdAt,
              startedAt: Value(course.startedAt),
              completedAt: Value(course.completedAt),
            ),
          );

      // حفظ أيام الكورس وتمارينها ومجموعاتها.
      for (final day in course.days) {
        await database
            .into(database.courseDays)
            .insert(
              db.CourseDaysCompanion.insert(
                id: day.id,
                courseId: course.id,
                dayOrder: day.dayOrder,
                name: day.name,
                isRestDay: Value(day.isRestDay),
              ),
            );

        for (final exercise in day.exercises) {
          final exerciseId = '${day.id}_exercise_${exercise.exerciseOrder}';

          await database
              .into(database.courseExercises)
              .insert(
                db.CourseExercisesCompanion.insert(
                  id: exerciseId,
                  courseDayId: day.id,
                  exerciseId: exercise.exerciseId,
                  exerciseData: exercise.exerciseData,
                  exerciseOrder: exercise.exerciseOrder,
                ),
              );

          for (final set in exercise.sets) {
            await database
                .into(database.courseExerciseSets)
                .insert(
                  db.CourseExerciseSetsCompanion.insert(
                    id: '${exerciseId}_set_${set.setNumber}',
                    courseExerciseId: exerciseId,
                    setNumber: set.setNumber,
                    targetWeight: Value(set.targetWeight),
                    targetReps: set.targetReps,
                  ),
                );
          }
        }
      }
    });
  }

  // جلب جميع الكورسات المحفوظة.
  Future<List<TrainingCourse>> getAllCourses() async {
    final rows = await (database.select(
      database.trainingCourses,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).get();

    if (rows.isEmpty) return [];

    final courseIds = rows.map((row) => row.id).toList();

    // جلب جميع أيام الكورسات.
    final dayRows =
        await (database.select(database.courseDays)
              ..where((table) => table.courseId.isIn(courseIds))
              ..orderBy([(table) => OrderingTerm.asc(table.dayOrder)]))
            .get();

    final dayIds = dayRows.map((row) => row.id).toList();

    // جلب جميع تمارين الأيام.
    final exerciseRows = dayIds.isEmpty
        ? <db.CourseExercise>[]
        : await (database.select(database.courseExercises)
                ..where((table) => table.courseDayId.isIn(dayIds))
                ..orderBy([(table) => OrderingTerm.asc(table.exerciseOrder)]))
              .get();

    final exerciseIds = exerciseRows.map((row) => row.id).toList();

    // جلب جميع مجموعات التمارين.
    final setRows = exerciseIds.isEmpty
        ? <db.CourseExerciseSet>[]
        : await (database.select(database.courseExerciseSets)
                ..where((table) => table.courseExerciseId.isIn(exerciseIds))
                ..orderBy([(table) => OrderingTerm.asc(table.setNumber)]))
              .get();

    // تجميع المجموعات حسب التمرين.
    final setsByExerciseId = <String, List<CourseExerciseSet>>{};

    for (final row in setRows) {
      setsByExerciseId
          .putIfAbsent(row.courseExerciseId, () => [])
          .add(
            CourseExerciseSet(
              setNumber: row.setNumber,
              targetWeight: row.targetWeight,
              targetReps: row.targetReps,
            ),
          );
    }

    // تجميع التمارين حسب اليوم.
    final exercisesByDayId = <String, List<CourseExercise>>{};

    for (final row in exerciseRows) {
      exercisesByDayId
          .putIfAbsent(row.courseDayId, () => [])
          .add(
            CourseExercise(
              exerciseId: row.exerciseId,
              exerciseData: row.exerciseData,
              exerciseOrder: row.exerciseOrder,
              sets: setsByExerciseId[row.id] ?? [],
            ),
          );
    }

    // تجميع الأيام حسب الكورس.
    final daysByCourseId = <String, List<CourseDay>>{};

    for (final row in dayRows) {
      daysByCourseId
          .putIfAbsent(row.courseId, () => [])
          .add(
            CourseDay(
              id: row.id,
              dayOrder: row.dayOrder,
              name: row.name,
              isRestDay: row.isRestDay,
              exercises: exercisesByDayId[row.id] ?? [],
            ),
          );
    }

    // بناء الكورسات وإرجاعها.
    return rows.map((row) {
      return TrainingCourse(
        id: row.id,
        name: row.name,
        durationDays: row.durationDays,
        status: CourseStatus.values.firstWhere(
          (status) => status.name == row.status,
          orElse: () => CourseStatus.draft,
        ),
        createdAt: row.createdAt,
        startedAt: row.startedAt,
        completedAt: row.completedAt,
        days: daysByCourseId[row.id] ?? [],
      );
    }).toList();
  }

  // جلب كورس محدد مع جميع أيامه وتمارينه ومجموعاته.
  Future<TrainingCourse?> getCourseById(String courseId) async {
    final rows = await (database.select(
      database.trainingCourses,
    )..where((table) => table.id.equals(courseId))).get();

    if (rows.isEmpty) return null;

    final row = rows.first;

    final dayRows =
        await (database.select(database.courseDays)
              ..where((table) => table.courseId.equals(courseId))
              ..orderBy([(table) => OrderingTerm.asc(table.dayOrder)]))
            .get();

    final dayIds = dayRows.map((day) => day.id).toList();

    final exerciseRows = dayIds.isEmpty
        ? <db.CourseExercise>[]
        : await (database.select(database.courseExercises)
                ..where((table) => table.courseDayId.isIn(dayIds))
                ..orderBy([(table) => OrderingTerm.asc(table.exerciseOrder)]))
              .get();

    final exerciseIds = exerciseRows.map((exercise) => exercise.id).toList();

    final setRows = exerciseIds.isEmpty
        ? <db.CourseExerciseSet>[]
        : await (database.select(database.courseExerciseSets)
                ..where((table) => table.courseExerciseId.isIn(exerciseIds))
                ..orderBy([(table) => OrderingTerm.asc(table.setNumber)]))
              .get();

    final setsByExerciseId = <String, List<CourseExerciseSet>>{};

    for (final set in setRows) {
      setsByExerciseId
          .putIfAbsent(set.courseExerciseId, () => [])
          .add(
            CourseExerciseSet(
              setNumber: set.setNumber,
              targetWeight: set.targetWeight,
              targetReps: set.targetReps,
            ),
          );
    }

    final exercisesByDayId = <String, List<CourseExercise>>{};

    for (final exercise in exerciseRows) {
      exercisesByDayId
          .putIfAbsent(exercise.courseDayId, () => [])
          .add(
            CourseExercise(
              exerciseId: exercise.exerciseId,
              exerciseData: exercise.exerciseData,
              exerciseOrder: exercise.exerciseOrder,
              sets: setsByExerciseId[exercise.id] ?? [],
            ),
          );
    }

    final days = dayRows.map((day) {
      return CourseDay(
        id: day.id,
        dayOrder: day.dayOrder,
        name: day.name,
        isRestDay: day.isRestDay,
        exercises: exercisesByDayId[day.id] ?? [],
      );
    }).toList();

    return TrainingCourse(
      id: row.id,
      name: row.name,
      durationDays: row.durationDays,
      status: CourseStatus.values.firstWhere(
        (status) => status.name == row.status,
        orElse: () => CourseStatus.draft,
      ),
      createdAt: row.createdAt,
      startedAt: row.startedAt,
      completedAt: row.completedAt,
      days: days,
    );
  }

  // جلب الكورس النشط.
  Future<TrainingCourse?> getActiveCourse() async {
    final row = await (database.select(
      database.trainingCourses,
    )..where((table) => table.status.equals('active'))).getSingleOrNull();

    if (row == null) return null;

    return getCourseById(row.id);
  }

  // تفعيل الكورس وبدء احتساب مدته.
  Future<void> activateCourse(String courseId) async {
    await database.transaction(() async {
      // التحقق من وجود الكورس.
      final course = await (database.select(
        database.trainingCourses,
      )..where((table) => table.id.equals(courseId))).getSingleOrNull();

      if (course == null) {
        throw StateError('Training course not found.');
      }

      if (course.status != CourseStatus.draft.name) {
        throw StateError('Only draft courses can be activated.');
      }

      // التأكد من عدم وجود كورس نشط آخر.
      final activeCourse = await (database.select(
        database.trainingCourses,
      )..where((table) => table.status.equals('active'))).getSingleOrNull();

      if (activeCourse != null) {
        throw StateError('Another training course is already active.');
      }

      // بدء الكورس وتسجيل وقت البداية.
      await (database.update(
        database.trainingCourses,
      )..where((table) => table.id.equals(courseId))).write(
        db.TrainingCoursesCompanion(
          status: const Value('active'),
          startedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  // إكمال الكورس والاحتفاظ بسجله.
  Future<void> completeCourse(String courseId) async {
    final course = await (database.select(
      database.trainingCourses,
    )..where((table) => table.id.equals(courseId))).getSingleOrNull();

    if (course == null) {
      throw StateError('Training course not found.');
    }

    if (course.status != CourseStatus.active.name) {
      throw StateError('Only active courses can be completed.');
    }

    await (database.update(
      database.trainingCourses,
    )..where((table) => table.id.equals(courseId))).write(
      db.TrainingCoursesCompanion(
        status: const Value('completed'),
        completedAt: Value(DateTime.now()),
      ),
    );
  }

  // حذف مسودة كورس فقط.
  Future<void> deleteDraftCourse(String courseId) async {
    final course = await (database.select(
      database.trainingCourses,
    )..where((table) => table.id.equals(courseId))).getSingleOrNull();

    if (course == null) {
      throw StateError('Training course not found.');
    }

    if (course.status != CourseStatus.draft.name) {
      throw StateError('Only draft courses can be deleted.');
    }

    await (database.delete(
      database.trainingCourses,
    )..where((table) => table.id.equals(courseId))).go();
  }

  // التحقق من انتهاء مدة الكورس.
  Future<bool> hasCourseExpired(String courseId) async {
    final course = await getCourseById(courseId);

    if (course == null || !course.isActive || course.startedAt == null) {
      return false;
    }

    final today = DateTime.now();
    final startDate = course.startedAt!;

    final startDay = DateTime(startDate.year, startDate.month, startDate.day);

    final currentDay = DateTime(today.year, today.month, today.day);

    final elapsedDays = currentDay.difference(startDay).inDays;

    return elapsedDays >= course.durationDays;
  }

  // إكمال الكورس تلقائياً عند انتهاء مدته.
  Future<bool> completeCourseIfExpired(String courseId) async {
    final expired = await hasCourseExpired(courseId);

    if (!expired) return false;

    await completeCourse(courseId);
    return true;
  }
}
