import 'package:flutter/widgets.dart';

import 'locale_manager.dart';

class LocaleScope extends InheritedNotifier<LocaleManager> {
  const LocaleScope({
    super.key,
    required LocaleManager notifier,
    required super.child,
  }) : super(notifier: notifier);

  static LocaleManager of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<LocaleScope>();

    assert(scope != null, 'LocaleScope not found in widget tree');

    return scope!.notifier!;
  }
}