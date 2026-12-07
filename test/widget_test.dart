import 'package:flutter_test/flutter_test.dart';
import 'package:fit_forge/main.dart';
import 'package:fit_forge/data/local/app_database.dart';
import 'package:drift/native.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_forge/repositories/auth_repository.dart';

class FakeAuthRepository extends AuthRepository {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> get authStateChanges => Stream.value(null);
}

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('FitForge app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      FitForgeApp(
        database: database,
        authRepository: FakeAuthRepository(),
      ));

    await tester.pump();
await tester.pump(const Duration(seconds: 1));

    expect(find.text('FitForge'), findsOneWidget);
  });
}
