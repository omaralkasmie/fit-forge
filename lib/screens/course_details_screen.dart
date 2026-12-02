import 'package:flutter/material.dart';

import '../models/training_course.dart';
import '../services/course_scope.dart';
import '../utils/exercise_json_mapper.dart';
import '../models/course_day.dart';

class CourseDetailsScreen extends StatefulWidget {
  final TrainingCourse course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  bool _isStarting = false;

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

    return Container(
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
                      '0 / $totalExercises',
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
                  child: const LinearProgressIndicator(
                    value: 0,
                    minHeight: 7,
                    backgroundColor: Color(0xFF292747),
                    valueColor: AlwaysStoppedAnimation(Color(0xFF9B5CFF)),
                  ),
                ),
              ],
            ),
    );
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
