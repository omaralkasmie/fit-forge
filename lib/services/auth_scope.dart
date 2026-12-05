import 'package:flutter/widgets.dart';

import 'auth_manager.dart';

class AuthScope extends InheritedNotifier<AuthManager> {
  const AuthScope({
    super.key,
    required AuthManager notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AuthManager of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AuthScope>();

    assert(scope != null, 'AuthScope not found in widget tree');

    return scope!.notifier!;
  }
}