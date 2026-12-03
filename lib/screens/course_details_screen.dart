import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/training_course.dart';
import '../services/course_scope.dart';
import '../utils/exercise_json_mapper.dart';
import '../models/course_day.dart';
import '../routes/app_router.dart';
import '../services/workout_scope.dart';
import '../models/workout_history_item.dart';

class CourseDetailsScreen extends StatefulWidget {
  final TrainingCourse course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  bool _isStarting = false;

  bool _hasLoadedWorkoutHistory = false;

  Map<String, int> _completedExercisesByDay = {};

  Future<void> _startCourse() async {
    if (_isStarting) return;

    setState(() => _isStarting = true);

    try {
      await CourseScope.of(context).startCourse(widget.course.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم بدء الكورس بنجاح!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error is StateError
                ? error.message
                : 'تعذر بدء الكورس، حاول مرة أخرى',
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isStarting = false);
      }
    }
  }

  void _startCourseDay(CourseDay day) {
    if (day.isRestDay) return;

    if (!widget.course.isActive) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب بدء الكورس أولاً'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final workoutManager = WorkoutScope.of(context);

    workoutManager.startCourseWorkout(
      courseId: widget.course.id,
      courseDay: day,
    );

    final session = workoutManager.session;

    if (session == null ||
        session.courseId != widget.course.id ||
        session.courseDayId != day.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تعذر بدء التمرين. تحقق من وجود جلسة تدريب أخرى نشطة.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    context.push(AppRouter.activeWorkout);
  }

  List<String> _getTargetMuscles(CourseDay day) {
    final muscles = <String>{};

    for (final courseExercise in day.exercises) {
      final exercise = ExerciseJsonMapper.decode(courseExercise.exerciseData);

      if (exercise.muscleGroup.trim().isNotEmpty) {
        muscles.add(exercise.muscleGroup.trim());
      }
    }

    return muscles.toList();
  }

  Widget _buildDayCard(CourseDay day) {
    final totalExercises = day.exercises.length;
    final targetMuscles = _getTargetMuscles(day);
    final completedExercises = _completedExercisesByDay[day.id] ?? 0;
    return InkWell(
      onTap: day.isRestDay ? null : () => _startCourseDay(day),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF15182F),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF292747)),
        ),
        child: day.isRestDay
            ? Row(
                children: [
                  const Icon(
                    Icons.self_improvement,
                    color: Color(0xFF20D6A1),
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'يوم راحة واستشفاء',
                          style: TextStyle(
                            color: Color(0xFF20D6A1),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_left, color: Colors.white70),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          day.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_left,
                        color: Color(0xFF9B5CFF),
                        size: 28,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    targetMuscles.join(' مع '),
                    style: const TextStyle(
                      color: Color(0xFFB58AFF),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '$completedExercises / $totalExercises',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'التمارين المكتملة',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: totalExercises == 0
                          ? 0
                          : (_completedExercisesByDay[day.id] ?? 0) /
                                totalExercises,
                      minHeight: 7,
                      backgroundColor: const Color(0xFF292747),
                      valueColor: const AlwaysStoppedAnimation(
                        Color(0xFF9B5CFF),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> _loadWorkoutHistory() async {
    final workoutManager = WorkoutScope.of(context);
    final course = widget.course;
    final startedAt = course.startedAt;

    if (!course.isActive || startedAt == null || course.days.isEmpty) {
      if (!mounted) return;

      setState(() {
        _completedExercisesByDay = {};
      });
      return;
    }

    final history = await workoutManager.getWorkoutHistoryItems();

    // تحديد بداية دورة التقدم الحالية.
    final startDate = DateTime(startedAt.year, startedAt.month, startedAt.day);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final elapsedDays = today.difference(startDate).inDays;

    if (elapsedDays < 0) return;

    final cycleLength = course.days.length;

    // البحث عن آخر يوم راحة انتهى قبل اليوم الحالي.
    int lastRestDay = -1;

    for (var i = 0; i < cycleLength; i++) {
      if (!course.days[i].isRestDay) continue;

      final occurrence = elapsedDays - ((elapsedDays - i) % cycleLength);

      final restDayOccurrence = occurrence < elapsedDays
          ? occurrence
          : occurrence - cycleLength;

      if (restDayOccurrence >= 0 && restDayOccurrence > lastRestDay) {
        lastRestDay = restDayOccurrence;
      }
    }

    // بداية التقدم الجديد هي اليوم التالي لآخر يوم راحة.
    final cycleStartDay = lastRestDay + 1;

    final cycleStart = startDate.add(Duration(days: cycleStartDay));

    final cycleEnd = today.add(const Duration(days: 1));
    // الاحتفاظ فقط بجلسات دورة التدريب الحالية.
    final latestSessionsByDay = <String, WorkoutHistoryItem>{};

    for (final item in history) {
      if (item.courseId != course.id || item.courseDayId == null) {
        continue;
      }

      if (item.startTime.isBefore(cycleStart) ||
          !item.startTime.isBefore(cycleEnd)) {
        continue;
      }

      final latest = latestSessionsByDay[item.courseDayId];

      if (latest == null || item.endTime.isAfter(latest.endTime)) {
        latestSessionsByDay[item.courseDayId!] = item;
      }
    }

    final completedByDay = <String, int>{};

    for (final entry in latestSessionsByDay.entries) {
      final details = await workoutManager.getWorkoutDetails(entry.value.id);

      if (details == null) continue;

      completedByDay[entry.key] = details.exercises.where((exercise) {
        return exercise.sets.isNotEmpty &&
            exercise.sets.every((set) => set.isCompleted);
      }).length;
    }

    if (!mounted) return;

    setState(() {
      _completedExercisesByDay = completedByDay;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_hasLoadedWorkoutHistory) return;

    _hasLoadedWorkoutHistory = true;
    _loadWorkoutHistory();
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B12),
      appBar: AppBar(
        title: const Text(
          'تفاصيل الكورس',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0B0B12),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'مدة الكورس: ${course.durationDays} يوم',
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            const Text(
              'أيام الكورس',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...course.days.map(_buildDayCard),
          ],
        ),
      ),
      bottomNavigationBar: course.isDraft
          ? SafeArea(
              minimum: const EdgeInsets.all(16),
              child: SizedBox(
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: _isStarting ? null : _startCourse,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7138FF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: _isStarting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.play_arrow),
                  label: Text(
                    _isStarting ? 'جارٍ بدء الكورس...' : 'ابدأ الكورس',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
