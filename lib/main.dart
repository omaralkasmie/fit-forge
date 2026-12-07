import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';

import 'firebase_options.dart';

import 'l10n/app_localizations.dart';
import 'routes/app_router.dart';

import 'services/workout_manager.dart';
import 'services/workout_scope.dart';
import 'services/training_program_manager.dart';
import 'services/training_program_scope.dart';
import 'services/user_manager.dart';
import 'services/user_scope.dart';
import 'services/course_manager.dart';
import 'services/course_scope.dart';
import 'services/auth_manager.dart';
import 'services/auth_scope.dart';
import 'services/locale_manager.dart';
import 'services/locale_scope.dart';

import 'data/local/app_database.dart' hide UserProfile;

import 'repositories/workout_repository.dart';
import 'repositories/training_program_repository.dart';
import 'repositories/training_cycle_repository.dart';
import 'repositories/active_workout_repository.dart';
import 'repositories/user_repository.dart';
import 'repositories/course_repository.dart';
import 'repositories/auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const FitForgeApp());
}

class FitForgeApp extends StatefulWidget {
  final AppDatabase? database;
  final AuthRepository? authRepository;

  const FitForgeApp({
    super.key,
     this.database,
     this.authRepository,
     });

  @override
  State<FitForgeApp> createState() => _FitForgeAppState();
}

class _FitForgeAppState extends State<FitForgeApp> {
  late final AppDatabase _database;

  late final GoRouter _appRouter;
  late final WorkoutRepository _workoutRepository;
  late final ActiveWorkoutRepository _activeWorkoutRepository;
  late final TrainingProgramRepository _trainingProgramRepository;
  late final TrainingCycleRepository _trainingCycleRepository;
  late final UserRepository _userRepository;
  late final CourseRepository _courseRepository;
  late final CourseManager _courseManager;

  late final WorkoutManager _workoutManager;
  late final TrainingProgramManager _trainingProgramManager;
  late final UserManager _userManager;

  late final Future<void> _workoutInitialization;
  late final Future<void> _userInitialization;
  late final Future<void> _appInitialization;
  late final Future<void> _courseInitialization;
  late final AuthRepository _authRepository;
  late final AuthManager _authManager;
  late final LocaleManager _localeManager;
  late final Future<void> _localeInitialization;

  String? _lastAuthUserId;
  bool _hasHandledAuthState = false;

  void _handleAuthChanged() {
    final userId = _authManager.currentUser?.uid;

    if (_hasHandledAuthState && userId == _lastAuthUserId) {
      return;
    }

    _hasHandledAuthState = true;
    _lastAuthUserId = userId;

    if (userId == null) {
      _userManager.clearProfile();
    } else {
      _userManager.loadProfile(userId);
    }
  }

  @override
  void initState() {
    super.initState();

    _localeManager = LocaleManager();
_localeManager.addListener(_handleLocaleChanged);
_localeInitialization = _localeManager.loadLocale();

    _authRepository = widget.authRepository ?? AuthRepository();
    _authManager = AuthManager(_authRepository);
    _appRouter = createAppRouter(_authManager);

    // Database
    _database = widget.database ?? AppDatabase();

    // Repositories
    _workoutRepository = WorkoutRepository(_database);
    _activeWorkoutRepository = ActiveWorkoutRepository(_database);
    _trainingProgramRepository = TrainingProgramRepository(_database);
    _trainingCycleRepository = TrainingCycleRepository(_database);
    _userRepository = UserRepository(_database);
    _userManager = UserManager(_userRepository);
    _lastAuthUserId = _authManager.currentUser?.uid;
    _hasHandledAuthState = true;

    _userInitialization = _lastAuthUserId == null
        ? Future<void>.value()
        : _userManager.loadProfile(_lastAuthUserId!);

    _authManager.addListener(_handleAuthChanged);
    _courseRepository = CourseRepository(_database);
    _courseManager = CourseManager(_courseRepository);

    // Managers
    _workoutManager = WorkoutManager(
      workoutRepository: _workoutRepository,
      trainingCycleRepository: _trainingCycleRepository,
      activeWorkoutRepository: _activeWorkoutRepository,
    );

    _trainingProgramManager = TrainingProgramManager(
      _trainingProgramRepository,
    );

    // Initialization
    _workoutInitialization = _workoutManager.restoreActiveWorkout();

    _courseInitialization = _courseManager.loadCourses().then((_) async {
      await _courseManager.checkCourseExpiration();
    });

    _trainingProgramManager.loadPrograms();

    _appInitialization = Future.wait([
      _workoutInitialization,
      _userInitialization,
      _courseInitialization,
      _localeInitialization,
    ]).then((_) {});
  }

  void _handleLocaleChanged() {
  if (mounted) {
    setState(() {});
  }
}

  @override
  void dispose() {
    _workoutManager.dispose();
    _trainingProgramManager.dispose();
    _userManager.dispose();
    _courseManager.dispose();
    _authManager.removeListener(_handleAuthChanged);
    _authManager.dispose();
    _database.close();
    _appRouter.dispose();
    _localeManager.removeListener(_handleLocaleChanged);
    _localeManager.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _appInitialization,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return MaterialApp(
            home: Scaffold(
              backgroundColor: const Color(0xFF0B0B12),
              body: const Center(
                child: CircularProgressIndicator(color: Color(0xFF9B5CFF)),
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(
              backgroundColor: const Color(0xFF0B0B12),
              body: const Center(
                child: Text(
                  'حدث خطأ أثناء تهيئة التطبيق',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        }

        return AuthScope(
          notifier: _authManager,
          child: UserScope(
            notifier: _userManager,
            child: WorkoutScope(
              notifier: _workoutManager,
              child: TrainingProgramScope(
                notifier: _trainingProgramManager,
                child: CourseScope(
                  manager: _courseManager,
                  child: LocaleScope(
                    notifier: _localeManager,
                  child: MaterialApp.router(
                    debugShowCheckedModeBanner: false,
                    onGenerateTitle: (context) =>
                        AppLocalizations.of(context)!.appName,
                    theme: ThemeData(
                      brightness: Brightness.dark,
                      scaffoldBackgroundColor: const Color(0xFF0B0B12),
                      colorScheme: ColorScheme.fromSeed(
                        seedColor: const Color(0xFF9B5CFF),
                        brightness: Brightness.dark,
                      ),
                      useMaterial3: true,
                    ),
                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    locale: _localeManager.locale,
                    supportedLocales: AppLocalizations.supportedLocales,
                    routerConfig: _appRouter,
                  ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
