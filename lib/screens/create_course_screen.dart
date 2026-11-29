import 'package:flutter/material.dart';

import '../models/exercise.dart';
import '../data/workouts/exercise_library.dart';
import '../models/course_day.dart';
import '../models/course_exercise.dart';
import '../models/course_exercise_set.dart';
import '../models/training_course.dart';
import '../services/course_scope.dart';
import '../utils/exercise_json_mapper.dart';

class CreateCourseScreen extends StatefulWidget {
  const CreateCourseScreen({super.key});

  @override
  State<CreateCourseScreen> createState() => _CreateCourseScreenState();
}

class _CreateCourseScreenState extends State<CreateCourseScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _durationController = TextEditingController();

  final List<Map<String, dynamic>> _courseDays = [];

  List<Exercise> _availableExercises = [];
  bool _isLoadingExercises = true;
  bool _isSaving = false;
  String? _exerciseLoadError;

  void _addCourseDay({bool isRestDay = false}) {
    setState(() {
      final dayNumber = _courseDays.length + 1;

      _courseDays.add({
        'name': isRestDay ? 'يوم الراحة' : 'اليوم $dayNumber',
        'isRestDay': isRestDay,
        'exercises': <Exercise>[],
      });
    });
  }

  Widget _buildSelectedExercises(Map<String, dynamic> day) {
    final exercises = day['exercises'] as List<Exercise>;

    if (exercises.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 8),
        child: Text(
          'لم تتم إضافة تمارين بعد',
          style: TextStyle(color: Colors.white38, fontSize: 12),
        ),
      );
    }

    return Column(
      children: exercises.map((exercise) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildExerciseSettings(day, exercise),

            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.fitness_center,
                    color: Color(0xFF9B5CFF),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exercise.name,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      setState(() {
                        exercises.removeWhere((item) => item.id == exercise.id);

                        final settings =
                            day['exerciseSettings'] as Map<String, dynamic>;

                        settings.remove(exercise.id);
                      });
                    },
                    icon: const Icon(
                      Icons.close,
                      color: Colors.redAccent,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  bool _validateCourse() {
    if (!_formKey.currentState!.validate()) {
      return false;
    }

    if (_courseDays.isEmpty) {
      _showValidationMessage('أضف أيام الدورة التدريبية أولاً');
      return false;
    }

    final trainingDays = _courseDays.where(
      (day) => !(day['isRestDay'] as bool),
    );

    if (trainingDays.isEmpty) {
      _showValidationMessage('يجب إضافة يوم تدريب واحد على الأقل');
      return false;
    }

    for (final day in _courseDays) {
      if ((day['name'] as String).trim().isEmpty) {
        _showValidationMessage('يرجى كتابة اسم كل يوم');
        return false;
      }

      if (!(day['isRestDay'] as bool)) {
        final exercises = day['exercises'] as List<Exercise>;

        if (exercises.isEmpty) {
          _showValidationMessage('أضف تمريناً واحداً على الأقل لكل يوم تدريبي');
          return false;
        }

        final settings = day['exerciseSettings'] as Map<String, dynamic>;

        for (final exercise in exercises) {
          final exerciseSettings =
              settings[exercise.id] as Map<String, dynamic>;

          final sets = exerciseSettings['sets'] as int;
          final reps = exerciseSettings['reps'] as int;
          final weight = exerciseSettings['weight'] as double;

          if (sets <= 0 || reps <= 0 || !weight.isFinite || weight < 0) {
            _showValidationMessage(
              'تحقق من المجموعات والتكرارات والوزن في ${exercise.name}',
            );
            return false;
          }
        }
      }
    }

    return true;
  }

  void _showValidationMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void initState() {
    super.initState();
    _loadExercises();
  }

  Future<void> _loadExercises() async {
    try {
      final exercises = await loadAllExercises();

      if (!mounted) return;

      setState(() {
        _availableExercises = exercises;
        _isLoadingExercises = false;
        _exerciseLoadError = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoadingExercises = false;
        _exerciseLoadError = error.toString();
      });
    }
  }

  Future<void> _showExercisePicker(int dayIndex) async {
    if (_isLoadingExercises) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('جارٍ تحميل التمارين...')));
      return;
    }

    if (_exerciseLoadError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر تحميل مكتبة التمارين')),
      );
      return;
    }

    final day = _courseDays[dayIndex];
    final currentExercises = List<Exercise>.from(
      day['exercises'] as List<Exercise>,
    );

    final selectedExercises = await showModalBottomSheet<List<Exercise>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF15182F),
      builder: (context) {
        return _ExercisePickerSheet(
          exercises: _availableExercises,
          initialSelection: currentExercises,
        );
      },
    );

    if (!mounted || selectedExercises == null) return;

    setState(() {
      final oldSettings = Map<String, dynamic>.from(
        day['exerciseSettings'] as Map? ?? {},
      );

      final newSettings = <String, dynamic>{};

      for (final exercise in selectedExercises) {
        newSettings[exercise.id] =
            oldSettings[exercise.id] ??
            {
              'sets': exercise.suggestedSets,
              'reps': exercise.suggestedReps,
              'weight': 0.0,
            };
      }

      day['exercises'] = selectedExercises;
      day['exerciseSettings'] = newSettings;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Widget _buildCourseDayCard(int index) {
    final day = _courseDays[index];
    final isRestDay = day['isRestDay'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF15182F),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF9B5CFF).withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isRestDay ? Icons.hotel : Icons.fitness_center,
                color: isRestDay ? Colors.greenAccent : const Color(0xFF9B5CFF),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  initialValue: day['name'] as String,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'اسم اليوم',
                    hintStyle: TextStyle(color: Colors.white38),
                  ),
                  onChanged: (value) {
                    day['name'] = value;
                  },
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _courseDays.removeAt(index);
                  });
                },
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              ),
            ],
          ),
          if (!isRestDay) ...[
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => _showExercisePicker(index),
                icon: const Icon(Icons.add, color: Color(0xFF9B5CFF)),
                label: const Text(
                  'اختيار التمارين',
                  style: TextStyle(color: Color(0xFF9B5CFF)),
                ),
              ),
            ),
            _buildSelectedExercises(day),
          ],
        ],
      ),
    );
  }

  Widget _buildExerciseSettings(Map<String, dynamic> day, Exercise exercise) {
    final settings =
        day['exerciseSettings'][exercise.id] as Map<String, dynamic>;

    Widget numberField({
      required String label,
      required String key,
      required int defaultValue,
    }) {
      return Expanded(
        child: TextFormField(
          initialValue: '${settings[key] ?? defaultValue}',
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white54, fontSize: 12),
            filled: true,
            fillColor: const Color(0xFF0B0B12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (value) {
            final parsed = int.tryParse(value);
            if (parsed != null && parsed >= 0) {
              settings[key] = parsed;
            }
          },
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0B12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exercise.name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              numberField(
                label: 'المجموعات',
                key: 'sets',
                defaultValue: exercise.suggestedSets,
              ),
              const SizedBox(width: 8),
              numberField(
                label: 'التكرارات',
                key: 'reps',
                defaultValue: exercise.suggestedReps,
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextFormField(
            initialValue: '${settings['weight'] ?? 0.0}',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'الوزن المستهدف (كغم)',
              labelStyle: const TextStyle(color: Colors.white54),
              filled: true,
              fillColor: const Color(0xFF15182F),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              final parsed = double.tryParse(value);
              if (parsed != null && parsed >= 0 && parsed.isFinite) {
                settings['weight'] = parsed;
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> _saveCourse() async {
    if (_isSaving || !_validateCourse()) return;

    setState(() => _isSaving = true);

    try {
      final now = DateTime.now();
      final courseId = 'course_${now.microsecondsSinceEpoch}';

      final days = <CourseDay>[];

      for (var dayIndex = 0; dayIndex < _courseDays.length; dayIndex++) {
        final day = _courseDays[dayIndex];
        final isRestDay = day['isRestDay'] as bool;

        final courseExercises = <CourseExercise>[];

        if (!isRestDay) {
          final exercises = day['exercises'] as List<Exercise>;
          final settings = day['exerciseSettings'] as Map<String, dynamic>;

          for (
            var exerciseIndex = 0;
            exerciseIndex < exercises.length;
            exerciseIndex++
          ) {
            final exercise = exercises[exerciseIndex];
            final exerciseSettings =
                settings[exercise.id] as Map<String, dynamic>;

            final setCount = exerciseSettings['sets'] as int;
            final reps = exerciseSettings['reps'] as int;
            final weight = (exerciseSettings['weight'] as num).toDouble();

            final sets = List.generate(
              setCount,
              (index) => CourseExerciseSet(
                setNumber: index + 1,
                targetWeight: weight,
                targetReps: reps,
              ),
            );

            courseExercises.add(
              CourseExercise(
                exerciseId: exercise.id,
                exerciseData: ExerciseJsonMapper.encode(exercise),
                exerciseOrder: exerciseIndex + 1,
                sets: sets,
              ),
            );
          }
        }

        days.add(
          CourseDay(
            id: '${courseId}_day_${dayIndex + 1}',
            dayOrder: dayIndex + 1,
            name: (day['name'] as String).trim(),
            isRestDay: isRestDay,
            exercises: courseExercises,
          ),
        );
      }

      final course = TrainingCourse(
        id: courseId,
        name: _nameController.text.trim(),
        durationDays: int.parse(_durationController.text.trim()),
        createdAt: now,
        days: days,
      );

      await CourseScope.of(context).saveCourse(course);

      if (!mounted) return;

      Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        _showValidationMessage('تعذر حفظ الكورس، حاول مرة أخرى');
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B12),
      appBar: AppBar(
        title: const Text(
          'إنشاء كورس جديد',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0B0B12),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'معلومات الكورس',
              style: TextStyle(
                color: Color(0xFF9B5CFF),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration(
                label: 'اسم الكورس',
                hint: 'مثال: كورس التضخيم - الشهر الأول',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال اسم الكورس';
                }
                return null;
              },
            ),

            const SizedBox(height: 18),

            TextFormField(
              controller: _durationController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration(
                label: 'مدة الكورس بالأيام',
                hint: 'مثال: 30',
              ),
              validator: (value) {
                final duration = int.tryParse(value ?? '');

                if (duration == null || duration <= 0) {
                  return 'أدخل مدة صحيحة أكبر من صفر';
                }

                return null;
              },
            ),
            const SizedBox(height: 30),

            const Text(
              'أيام الدورة التدريبية',
              style: TextStyle(
                color: Color(0xFF9B5CFF),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            ...List.generate(
              _courseDays.length,
              (index) => _buildCourseDayCard(index),
            ),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _addCourseDay(),
                    icon: const Icon(Icons.add),
                    label: const Text('يوم تدريب'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _addCourseDay(isRestDay: true),
                    icon: const Icon(Icons.hotel),
                    label: const Text('يوم راحة'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isSaving ? null : _saveCourse,
              icon: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save),
              label: Text(_isSaving ? 'جارٍ الحفظ...' : 'حفظ الكورس'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7138FF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: Colors.white70),
      hintStyle: const TextStyle(color: Colors.white38),
      filled: true,
      fillColor: const Color(0xFF15182F),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: const Color(0xFF9B5CFF).withValues(alpha: 0.25),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF9B5CFF)),
      ),
      errorStyle: const TextStyle(color: Colors.redAccent),
    );
  }
}

class _ExercisePickerSheet extends StatefulWidget {
  final List<Exercise> exercises;
  final List<Exercise> initialSelection;

  const _ExercisePickerSheet({
    required this.exercises,
    required this.initialSelection,
  });

  @override
  State<_ExercisePickerSheet> createState() => _ExercisePickerSheetState();
}

class _ExercisePickerSheetState extends State<_ExercisePickerSheet> {
  final TextEditingController _searchController = TextEditingController();

  late List<Exercise> _selectedExercises;

  @override
  void initState() {
    super.initState();
    _selectedExercises = List.from(widget.initialSelection);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Exercise> get _filteredExercises {
    final query = _searchController.text.trim().toLowerCase();

    if (query.isEmpty) return widget.exercises;

    return widget.exercises.where((exercise) {
      return exercise.name.toLowerCase().contains(query) ||
          exercise.muscleGroup.toLowerCase().contains(query) ||
          (exercise.nameEn?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  void _toggleExercise(Exercise exercise) {
    setState(() {
      final exists = _selectedExercises.any((item) => item.id == exercise.id);

      if (exists) {
        _selectedExercises.removeWhere((item) => item.id == exercise.id);
      } else {
        _selectedExercises.add(exercise);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final exercises = _filteredExercises;

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'اختيار التمارين',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '${_selectedExercises.length} محدد',
                    style: const TextStyle(color: Color(0xFF9B5CFF)),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'ابحث عن تمرين أو مجموعة عضلية',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF9B5CFF),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF0B0B12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: exercises.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد تمارين مطابقة',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView.builder(
                      itemCount: exercises.length,
                      itemBuilder: (context, index) {
                        final exercise = exercises[index];

                        final isSelected = _selectedExercises.any(
                          (item) => item.id == exercise.id,
                        );

                        return CheckboxListTile(
                          value: isSelected,
                          onChanged: (_) => _toggleExercise(exercise),
                          activeColor: const Color(0xFF9B5CFF),
                          checkColor: Colors.white,
                          title: Text(
                            exercise.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            exercise.muscleGroup,
                            style: const TextStyle(color: Colors.white54),
                          ),
                        );
                      },
                    ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, _selectedExercises);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7138FF),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'تأكيد الاختيار',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
