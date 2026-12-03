import 'package:flutter/material.dart';

import '../services/course_scope.dart';
import '../models/training_course.dart';

import 'package:go_router/go_router.dart';

import '../routes/app_router.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildActiveCourseCard(TrainingCourse course) {
    return _AnimatedGlow(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF15182F),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFF9B5CFF).withValues(alpha: 0.5),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            context.push(AppRouter.courseDetails, extra: course);
          },
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.fitness_center, color: Color(0xFF9B5CFF)),
                    SizedBox(width: 10),
                    Text(
                      'الكورس النشط',
                      style: TextStyle(
                        color: Color(0xFF9B5CFF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white54,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  course.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'مدة الكورس: ${course.durationDays} يوم',
                  style: const TextStyle(color: Colors.white70),
                ),
                if (course.startedAt != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    'تاريخ البدء: ${course.startedAt!.day}/${course.startedAt!.month}/${course.startedAt!.year}',
                    style: const TextStyle(color: Colors.white54),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDraftCard(TrainingCourse course) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF15182F),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          context.push(AppRouter.courseDetails, extra: course);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(
                Icons.fitness_center,
                color: Color(0xFF9B5CFF),
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'المدة: ${course.durationDays} يوم',
                      style: const TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white54,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletedCard(TrainingCourse course) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF15182F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  course.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.check_circle, color: Colors.greenAccent),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'المدة: ${course.durationDays} يوم',
            style: const TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyMessage(String message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(message, style: const TextStyle(color: Colors.white54)),
    );
  }

  Widget _buildNoCoursesState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.fitness_center,
              size: 72,
              color: const Color(0xFF9B5CFF).withValues(alpha: 0.7),
            ),
            const SizedBox(height: 20),
            const Text(
              'لا توجد كورسات تدريبية',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'أنشئ كورسك الأول ونظّم أيام تمارينك وراحتك',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final courseManager = CourseScope.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B12),
      appBar: AppBar(
        title: const Text(
          'الكورسات التدريبية',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0B0B12),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: AnimatedBuilder(
        animation: courseManager,
        builder: (context, child) {
          if (courseManager.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF9B5CFF)),
            );
          }

          if (courseManager.courses.isEmpty) {
            return _buildNoCoursesState();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('الكورس الحالي'),
                if (courseManager.activeCourse != null)
                  _buildActiveCourseCard(courseManager.activeCourse!)
                else
                  _buildEmptyMessage('لا يوجد كورس نشط حالياً'),

                const SizedBox(height: 20),

                _buildSectionTitle('المسودات'),
                if (courseManager.draftCourses.isEmpty)
                  _buildEmptyMessage('لا توجد مسودات حالياً')
                else
                  ...courseManager.draftCourses.map(_buildDraftCard),

                const SizedBox(height: 20),

                _buildSectionTitle('الكورسات المكتملة'),
                if (courseManager.completedCourses.isEmpty)
                  _buildEmptyMessage('لا توجد كورسات مكتملة حتى الآن')
                else
                  ...courseManager.completedCourses.map(_buildCompletedCard),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(AppRouter.createCourse);
        },
        backgroundColor: const Color(0xFF7138FF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'إنشاء كورس جديد',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _AnimatedGlow extends StatefulWidget {
  final Widget child;

  const _AnimatedGlow({required this.child});

  @override
  State<_AnimatedGlow> createState() => _AnimatedGlowState();
}

class _AnimatedGlowState extends State<_AnimatedGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _glowAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glowAnimation,
      child: widget.child,
      builder: (context, child) {
        final value = _glowAnimation.value;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9B5CFF)
                    .withValues(alpha: 0.12 + (value * 0.25)),
                blurRadius: 8 + (value * 18),
                spreadRadius: value * 2,
              ),
            ],
          ),
          child: child,
        );
      },
    );
  }
}
