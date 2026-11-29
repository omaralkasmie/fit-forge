import 'package:flutter/widgets.dart';

import 'course_manager.dart';

class CourseScope extends InheritedNotifier<CourseManager> {
  const CourseScope({
    super.key,
    required CourseManager manager,
    required super.child,
  }) : super(notifier: manager);

  static CourseManager of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CourseScope>();

    assert(scope != null, 'CourseScope not found in widget tree.');

    return scope!.notifier!;
  }
}
