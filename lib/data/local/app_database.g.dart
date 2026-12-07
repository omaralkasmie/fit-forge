// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programNameMeta = const VerificationMeta(
    'programName',
  );
  @override
  late final GeneratedColumn<String> programName = GeneratedColumn<String>(
    'program_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseDayIdMeta = const VerificationMeta(
    'courseDayId',
  );
  @override
  late final GeneratedColumn<String> courseDayId = GeneratedColumn<String>(
    'course_day_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    programName,
    courseId,
    courseDayId,
    startTime,
    endTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('program_name')) {
      context.handle(
        _programNameMeta,
        programName.isAcceptableOrUnknown(
          data['program_name']!,
          _programNameMeta,
        ),
      );
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    }
    if (data.containsKey('course_day_id')) {
      context.handle(
        _courseDayIdMeta,
        courseDayId.isAcceptableOrUnknown(
          data['course_day_id']!,
          _courseDayIdMeta,
        ),
      );
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      programName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_name'],
      ),
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      ),
      courseDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_day_id'],
      ),
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      )!,
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final String id;
  final String type;
  final String? programName;
  final String? courseId;
  final String? courseDayId;
  final DateTime startTime;
  final DateTime endTime;
  const WorkoutSession({
    required this.id,
    required this.type,
    this.programName,
    this.courseId,
    this.courseDayId,
    required this.startTime,
    required this.endTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || programName != null) {
      map['program_name'] = Variable<String>(programName);
    }
    if (!nullToAbsent || courseId != null) {
      map['course_id'] = Variable<String>(courseId);
    }
    if (!nullToAbsent || courseDayId != null) {
      map['course_day_id'] = Variable<String>(courseDayId);
    }
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      type: Value(type),
      programName: programName == null && nullToAbsent
          ? const Value.absent()
          : Value(programName),
      courseId: courseId == null && nullToAbsent
          ? const Value.absent()
          : Value(courseId),
      courseDayId: courseDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(courseDayId),
      startTime: Value(startTime),
      endTime: Value(endTime),
    );
  }

  factory WorkoutSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      programName: serializer.fromJson<String?>(json['programName']),
      courseId: serializer.fromJson<String?>(json['courseId']),
      courseDayId: serializer.fromJson<String?>(json['courseDayId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'programName': serializer.toJson<String?>(programName),
      'courseId': serializer.toJson<String?>(courseId),
      'courseDayId': serializer.toJson<String?>(courseDayId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
    };
  }

  WorkoutSession copyWith({
    String? id,
    String? type,
    Value<String?> programName = const Value.absent(),
    Value<String?> courseId = const Value.absent(),
    Value<String?> courseDayId = const Value.absent(),
    DateTime? startTime,
    DateTime? endTime,
  }) => WorkoutSession(
    id: id ?? this.id,
    type: type ?? this.type,
    programName: programName.present ? programName.value : this.programName,
    courseId: courseId.present ? courseId.value : this.courseId,
    courseDayId: courseDayId.present ? courseDayId.value : this.courseDayId,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
  );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      programName: data.programName.present
          ? data.programName.value
          : this.programName,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      courseDayId: data.courseDayId.present
          ? data.courseDayId.value
          : this.courseDayId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('programName: $programName, ')
          ..write('courseId: $courseId, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    programName,
    courseId,
    courseDayId,
    startTime,
    endTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.type == this.type &&
          other.programName == this.programName &&
          other.courseId == this.courseId &&
          other.courseDayId == this.courseDayId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<String> id;
  final Value<String> type;
  final Value<String?> programName;
  final Value<String?> courseId;
  final Value<String?> courseDayId;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<int> rowid;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.programName = const Value.absent(),
    this.courseId = const Value.absent(),
    this.courseDayId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    required String id,
    required String type,
    this.programName = const Value.absent(),
    this.courseId = const Value.absent(),
    this.courseDayId = const Value.absent(),
    required DateTime startTime,
    required DateTime endTime,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       startTime = Value(startTime),
       endTime = Value(endTime);
  static Insertable<WorkoutSession> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? programName,
    Expression<String>? courseId,
    Expression<String>? courseDayId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (programName != null) 'program_name': programName,
      if (courseId != null) 'course_id': courseId,
      if (courseDayId != null) 'course_day_id': courseDayId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String?>? programName,
    Value<String?>? courseId,
    Value<String?>? courseDayId,
    Value<DateTime>? startTime,
    Value<DateTime>? endTime,
    Value<int>? rowid,
  }) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      programName: programName ?? this.programName,
      courseId: courseId ?? this.courseId,
      courseDayId: courseDayId ?? this.courseDayId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (programName.present) {
      map['program_name'] = Variable<String>(programName.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (courseDayId.present) {
      map['course_day_id'] = Variable<String>(courseDayId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('programName: $programName, ')
          ..write('courseId: $courseId, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutExercisesTable extends WorkoutExercises
    with TableInfo<$WorkoutExercisesTable, WorkoutExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workout_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseNameMeta = const VerificationMeta(
    'exerciseName',
  );
  @override
  late final GeneratedColumn<String> exerciseName = GeneratedColumn<String>(
    'exercise_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseNameEnMeta = const VerificationMeta(
    'exerciseNameEn',
  );
  @override
  late final GeneratedColumn<String> exerciseNameEn = GeneratedColumn<String>(
    'exercise_name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _muscleGroupMeta = const VerificationMeta(
    'muscleGroup',
  );
  @override
  late final GeneratedColumn<String> muscleGroup = GeneratedColumn<String>(
    'muscle_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _muscleGroupEnMeta = const VerificationMeta(
    'muscleGroupEn',
  );
  @override
  late final GeneratedColumn<String> muscleGroupEn = GeneratedColumn<String>(
    'muscle_group_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exerciseOrderMeta = const VerificationMeta(
    'exerciseOrder',
  );
  @override
  late final GeneratedColumn<int> exerciseOrder = GeneratedColumn<int>(
    'exercise_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    exerciseId,
    exerciseName,
    exerciseNameEn,
    muscleGroup,
    muscleGroupEn,
    exerciseOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('exercise_name')) {
      context.handle(
        _exerciseNameMeta,
        exerciseName.isAcceptableOrUnknown(
          data['exercise_name']!,
          _exerciseNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseNameMeta);
    }
    if (data.containsKey('exercise_name_en')) {
      context.handle(
        _exerciseNameEnMeta,
        exerciseNameEn.isAcceptableOrUnknown(
          data['exercise_name_en']!,
          _exerciseNameEnMeta,
        ),
      );
    }
    if (data.containsKey('muscle_group')) {
      context.handle(
        _muscleGroupMeta,
        muscleGroup.isAcceptableOrUnknown(
          data['muscle_group']!,
          _muscleGroupMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muscleGroupMeta);
    }
    if (data.containsKey('muscle_group_en')) {
      context.handle(
        _muscleGroupEnMeta,
        muscleGroupEn.isAcceptableOrUnknown(
          data['muscle_group_en']!,
          _muscleGroupEnMeta,
        ),
      );
    }
    if (data.containsKey('exercise_order')) {
      context.handle(
        _exerciseOrderMeta,
        exerciseOrder.isAcceptableOrUnknown(
          data['exercise_order']!,
          _exerciseOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      exerciseName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_name'],
      )!,
      exerciseNameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_name_en'],
      ),
      muscleGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle_group'],
      )!,
      muscleGroupEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle_group_en'],
      ),
      exerciseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_order'],
      )!,
    );
  }

  @override
  $WorkoutExercisesTable createAlias(String alias) {
    return $WorkoutExercisesTable(attachedDatabase, alias);
  }
}

class WorkoutExercise extends DataClass implements Insertable<WorkoutExercise> {
  final String id;
  final String sessionId;
  final String exerciseId;
  final String exerciseName;
  final String? exerciseNameEn;
  final String muscleGroup;
  final String? muscleGroupEn;
  final int exerciseOrder;
  const WorkoutExercise({
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.exerciseName,
    this.exerciseNameEn,
    required this.muscleGroup,
    this.muscleGroupEn,
    required this.exerciseOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['exercise_name'] = Variable<String>(exerciseName);
    if (!nullToAbsent || exerciseNameEn != null) {
      map['exercise_name_en'] = Variable<String>(exerciseNameEn);
    }
    map['muscle_group'] = Variable<String>(muscleGroup);
    if (!nullToAbsent || muscleGroupEn != null) {
      map['muscle_group_en'] = Variable<String>(muscleGroupEn);
    }
    map['exercise_order'] = Variable<int>(exerciseOrder);
    return map;
  }

  WorkoutExercisesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutExercisesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      exerciseName: Value(exerciseName),
      exerciseNameEn: exerciseNameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseNameEn),
      muscleGroup: Value(muscleGroup),
      muscleGroupEn: muscleGroupEn == null && nullToAbsent
          ? const Value.absent()
          : Value(muscleGroupEn),
      exerciseOrder: Value(exerciseOrder),
    );
  }

  factory WorkoutExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutExercise(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      exerciseName: serializer.fromJson<String>(json['exerciseName']),
      exerciseNameEn: serializer.fromJson<String?>(json['exerciseNameEn']),
      muscleGroup: serializer.fromJson<String>(json['muscleGroup']),
      muscleGroupEn: serializer.fromJson<String?>(json['muscleGroupEn']),
      exerciseOrder: serializer.fromJson<int>(json['exerciseOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'exerciseName': serializer.toJson<String>(exerciseName),
      'exerciseNameEn': serializer.toJson<String?>(exerciseNameEn),
      'muscleGroup': serializer.toJson<String>(muscleGroup),
      'muscleGroupEn': serializer.toJson<String?>(muscleGroupEn),
      'exerciseOrder': serializer.toJson<int>(exerciseOrder),
    };
  }

  WorkoutExercise copyWith({
    String? id,
    String? sessionId,
    String? exerciseId,
    String? exerciseName,
    Value<String?> exerciseNameEn = const Value.absent(),
    String? muscleGroup,
    Value<String?> muscleGroupEn = const Value.absent(),
    int? exerciseOrder,
  }) => WorkoutExercise(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    exerciseName: exerciseName ?? this.exerciseName,
    exerciseNameEn: exerciseNameEn.present
        ? exerciseNameEn.value
        : this.exerciseNameEn,
    muscleGroup: muscleGroup ?? this.muscleGroup,
    muscleGroupEn: muscleGroupEn.present
        ? muscleGroupEn.value
        : this.muscleGroupEn,
    exerciseOrder: exerciseOrder ?? this.exerciseOrder,
  );
  WorkoutExercise copyWithCompanion(WorkoutExercisesCompanion data) {
    return WorkoutExercise(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      exerciseName: data.exerciseName.present
          ? data.exerciseName.value
          : this.exerciseName,
      exerciseNameEn: data.exerciseNameEn.present
          ? data.exerciseNameEn.value
          : this.exerciseNameEn,
      muscleGroup: data.muscleGroup.present
          ? data.muscleGroup.value
          : this.muscleGroup,
      muscleGroupEn: data.muscleGroupEn.present
          ? data.muscleGroupEn.value
          : this.muscleGroupEn,
      exerciseOrder: data.exerciseOrder.present
          ? data.exerciseOrder.value
          : this.exerciseOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercise(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseName: $exerciseName, ')
          ..write('exerciseNameEn: $exerciseNameEn, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('muscleGroupEn: $muscleGroupEn, ')
          ..write('exerciseOrder: $exerciseOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    exerciseId,
    exerciseName,
    exerciseNameEn,
    muscleGroup,
    muscleGroupEn,
    exerciseOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutExercise &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseName == this.exerciseName &&
          other.exerciseNameEn == this.exerciseNameEn &&
          other.muscleGroup == this.muscleGroup &&
          other.muscleGroupEn == this.muscleGroupEn &&
          other.exerciseOrder == this.exerciseOrder);
}

class WorkoutExercisesCompanion extends UpdateCompanion<WorkoutExercise> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<String> exerciseName;
  final Value<String?> exerciseNameEn;
  final Value<String> muscleGroup;
  final Value<String?> muscleGroupEn;
  final Value<int> exerciseOrder;
  final Value<int> rowid;
  const WorkoutExercisesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseName = const Value.absent(),
    this.exerciseNameEn = const Value.absent(),
    this.muscleGroup = const Value.absent(),
    this.muscleGroupEn = const Value.absent(),
    this.exerciseOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutExercisesCompanion.insert({
    required String id,
    required String sessionId,
    required String exerciseId,
    required String exerciseName,
    this.exerciseNameEn = const Value.absent(),
    required String muscleGroup,
    this.muscleGroupEn = const Value.absent(),
    required int exerciseOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       exerciseName = Value(exerciseName),
       muscleGroup = Value(muscleGroup),
       exerciseOrder = Value(exerciseOrder);
  static Insertable<WorkoutExercise> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseName,
    Expression<String>? exerciseNameEn,
    Expression<String>? muscleGroup,
    Expression<String>? muscleGroupEn,
    Expression<int>? exerciseOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseName != null) 'exercise_name': exerciseName,
      if (exerciseNameEn != null) 'exercise_name_en': exerciseNameEn,
      if (muscleGroup != null) 'muscle_group': muscleGroup,
      if (muscleGroupEn != null) 'muscle_group_en': muscleGroupEn,
      if (exerciseOrder != null) 'exercise_order': exerciseOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<String>? exerciseName,
    Value<String?>? exerciseNameEn,
    Value<String>? muscleGroup,
    Value<String?>? muscleGroupEn,
    Value<int>? exerciseOrder,
    Value<int>? rowid,
  }) {
    return WorkoutExercisesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseName: exerciseName ?? this.exerciseName,
      exerciseNameEn: exerciseNameEn ?? this.exerciseNameEn,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      muscleGroupEn: muscleGroupEn ?? this.muscleGroupEn,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseName.present) {
      map['exercise_name'] = Variable<String>(exerciseName.value);
    }
    if (exerciseNameEn.present) {
      map['exercise_name_en'] = Variable<String>(exerciseNameEn.value);
    }
    if (muscleGroup.present) {
      map['muscle_group'] = Variable<String>(muscleGroup.value);
    }
    if (muscleGroupEn.present) {
      map['muscle_group_en'] = Variable<String>(muscleGroupEn.value);
    }
    if (exerciseOrder.present) {
      map['exercise_order'] = Variable<int>(exerciseOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercisesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseName: $exerciseName, ')
          ..write('exerciseNameEn: $exerciseNameEn, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('muscleGroupEn: $muscleGroupEn, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetsTable extends WorkoutSets
    with TableInfo<$WorkoutSetsTable, WorkoutSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutExerciseIdMeta = const VerificationMeta(
    'workoutExerciseId',
  );
  @override
  late final GeneratedColumn<String> workoutExerciseId =
      GeneratedColumn<String>(
        'workout_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workout_exercises (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<int> setNumber = GeneratedColumn<int>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (set_number > 0)',
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (weight >= 0)',
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (reps >= 0)',
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutExerciseId,
    setNumber,
    weight,
    reps,
    isCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_exercise_id')) {
      context.handle(
        _workoutExerciseIdMeta,
        workoutExerciseId.isAcceptableOrUnknown(
          data['workout_exercise_id']!,
          _workoutExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutExerciseIdMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workoutExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_exercise_id'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_number'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
    );
  }

  @override
  $WorkoutSetsTable createAlias(String alias) {
    return $WorkoutSetsTable(attachedDatabase, alias);
  }
}

class WorkoutSet extends DataClass implements Insertable<WorkoutSet> {
  final String id;
  final String workoutExerciseId;
  final int setNumber;
  final double weight;
  final int reps;
  final bool isCompleted;
  const WorkoutSet({
    required this.id,
    required this.workoutExerciseId,
    required this.setNumber,
    required this.weight,
    required this.reps,
    required this.isCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_exercise_id'] = Variable<String>(workoutExerciseId);
    map['set_number'] = Variable<int>(setNumber);
    map['weight'] = Variable<double>(weight);
    map['reps'] = Variable<int>(reps);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  WorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetsCompanion(
      id: Value(id),
      workoutExerciseId: Value(workoutExerciseId),
      setNumber: Value(setNumber),
      weight: Value(weight),
      reps: Value(reps),
      isCompleted: Value(isCompleted),
    );
  }

  factory WorkoutSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSet(
      id: serializer.fromJson<String>(json['id']),
      workoutExerciseId: serializer.fromJson<String>(json['workoutExerciseId']),
      setNumber: serializer.fromJson<int>(json['setNumber']),
      weight: serializer.fromJson<double>(json['weight']),
      reps: serializer.fromJson<int>(json['reps']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutExerciseId': serializer.toJson<String>(workoutExerciseId),
      'setNumber': serializer.toJson<int>(setNumber),
      'weight': serializer.toJson<double>(weight),
      'reps': serializer.toJson<int>(reps),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  WorkoutSet copyWith({
    String? id,
    String? workoutExerciseId,
    int? setNumber,
    double? weight,
    int? reps,
    bool? isCompleted,
  }) => WorkoutSet(
    id: id ?? this.id,
    workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
    setNumber: setNumber ?? this.setNumber,
    weight: weight ?? this.weight,
    reps: reps ?? this.reps,
    isCompleted: isCompleted ?? this.isCompleted,
  );
  WorkoutSet copyWithCompanion(WorkoutSetsCompanion data) {
    return WorkoutSet(
      id: data.id.present ? data.id.value : this.id,
      workoutExerciseId: data.workoutExerciseId.present
          ? data.workoutExerciseId.value
          : this.workoutExerciseId,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      weight: data.weight.present ? data.weight.value : this.weight,
      reps: data.reps.present ? data.reps.value : this.reps,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSet(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weight: $weight, ')
          ..write('reps: $reps, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, workoutExerciseId, setNumber, weight, reps, isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSet &&
          other.id == this.id &&
          other.workoutExerciseId == this.workoutExerciseId &&
          other.setNumber == this.setNumber &&
          other.weight == this.weight &&
          other.reps == this.reps &&
          other.isCompleted == this.isCompleted);
}

class WorkoutSetsCompanion extends UpdateCompanion<WorkoutSet> {
  final Value<String> id;
  final Value<String> workoutExerciseId;
  final Value<int> setNumber;
  final Value<double> weight;
  final Value<int> reps;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const WorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.workoutExerciseId = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.weight = const Value.absent(),
    this.reps = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSetsCompanion.insert({
    required String id,
    required String workoutExerciseId,
    required int setNumber,
    required double weight,
    required int reps,
    required bool isCompleted,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workoutExerciseId = Value(workoutExerciseId),
       setNumber = Value(setNumber),
       weight = Value(weight),
       reps = Value(reps),
       isCompleted = Value(isCompleted);
  static Insertable<WorkoutSet> custom({
    Expression<String>? id,
    Expression<String>? workoutExerciseId,
    Expression<int>? setNumber,
    Expression<double>? weight,
    Expression<int>? reps,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutExerciseId != null) 'workout_exercise_id': workoutExerciseId,
      if (setNumber != null) 'set_number': setNumber,
      if (weight != null) 'weight': weight,
      if (reps != null) 'reps': reps,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSetsCompanion copyWith({
    Value<String>? id,
    Value<String>? workoutExerciseId,
    Value<int>? setNumber,
    Value<double>? weight,
    Value<int>? reps,
    Value<bool>? isCompleted,
    Value<int>? rowid,
  }) {
    return WorkoutSetsCompanion(
      id: id ?? this.id,
      workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
      setNumber: setNumber ?? this.setNumber,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutExerciseId.present) {
      map['workout_exercise_id'] = Variable<String>(workoutExerciseId.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<int>(setNumber.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weight: $weight, ')
          ..write('reps: $reps, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingProgramsTable extends TrainingPrograms
    with TableInfo<$TrainingProgramsTable, TrainingProgram> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionArMeta = const VerificationMeta(
    'descriptionAr',
  );
  @override
  late final GeneratedColumn<String> descriptionAr = GeneratedColumn<String>(
    'description_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelArMeta = const VerificationMeta(
    'levelAr',
  );
  @override
  late final GeneratedColumn<String> levelAr = GeneratedColumn<String>(
    'level_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelEnMeta = const VerificationMeta(
    'levelEn',
  );
  @override
  late final GeneratedColumn<String> levelEn = GeneratedColumn<String>(
    'level_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationWeeksMeta = const VerificationMeta(
    'durationWeeks',
  );
  @override
  late final GeneratedColumn<int> durationWeeks = GeneratedColumn<int>(
    'duration_weeks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<int> category = GeneratedColumn<int>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceProgramIdMeta = const VerificationMeta(
    'sourceProgramId',
  );
  @override
  late final GeneratedColumn<String> sourceProgramId = GeneratedColumn<String>(
    'source_program_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameAr,
    nameEn,
    descriptionAr,
    descriptionEn,
    levelAr,
    levelEn,
    durationWeeks,
    category,
    type,
    sourceProgramId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingProgram> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('description_ar')) {
      context.handle(
        _descriptionArMeta,
        descriptionAr.isAcceptableOrUnknown(
          data['description_ar']!,
          _descriptionArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionArMeta);
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionEnMeta);
    }
    if (data.containsKey('level_ar')) {
      context.handle(
        _levelArMeta,
        levelAr.isAcceptableOrUnknown(data['level_ar']!, _levelArMeta),
      );
    } else if (isInserting) {
      context.missing(_levelArMeta);
    }
    if (data.containsKey('level_en')) {
      context.handle(
        _levelEnMeta,
        levelEn.isAcceptableOrUnknown(data['level_en']!, _levelEnMeta),
      );
    } else if (isInserting) {
      context.missing(_levelEnMeta);
    }
    if (data.containsKey('duration_weeks')) {
      context.handle(
        _durationWeeksMeta,
        durationWeeks.isAcceptableOrUnknown(
          data['duration_weeks']!,
          _durationWeeksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationWeeksMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('source_program_id')) {
      context.handle(
        _sourceProgramIdMeta,
        sourceProgramId.isAcceptableOrUnknown(
          data['source_program_id']!,
          _sourceProgramIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrainingProgram map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingProgram(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      descriptionAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_ar'],
      )!,
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      )!,
      levelAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level_ar'],
      )!,
      levelEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level_en'],
      )!,
      durationWeeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_weeks'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      sourceProgramId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_program_id'],
      ),
    );
  }

  @override
  $TrainingProgramsTable createAlias(String alias) {
    return $TrainingProgramsTable(attachedDatabase, alias);
  }
}

class TrainingProgram extends DataClass implements Insertable<TrainingProgram> {
  final String id;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String descriptionEn;
  final String levelAr;
  final String levelEn;
  final int durationWeeks;
  final int category;
  final String type;
  final String? sourceProgramId;
  const TrainingProgram({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.levelAr,
    required this.levelEn,
    required this.durationWeeks,
    required this.category,
    required this.type,
    this.sourceProgramId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['description_ar'] = Variable<String>(descriptionAr);
    map['description_en'] = Variable<String>(descriptionEn);
    map['level_ar'] = Variable<String>(levelAr);
    map['level_en'] = Variable<String>(levelEn);
    map['duration_weeks'] = Variable<int>(durationWeeks);
    map['category'] = Variable<int>(category);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || sourceProgramId != null) {
      map['source_program_id'] = Variable<String>(sourceProgramId);
    }
    return map;
  }

  TrainingProgramsCompanion toCompanion(bool nullToAbsent) {
    return TrainingProgramsCompanion(
      id: Value(id),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      descriptionAr: Value(descriptionAr),
      descriptionEn: Value(descriptionEn),
      levelAr: Value(levelAr),
      levelEn: Value(levelEn),
      durationWeeks: Value(durationWeeks),
      category: Value(category),
      type: Value(type),
      sourceProgramId: sourceProgramId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceProgramId),
    );
  }

  factory TrainingProgram.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingProgram(
      id: serializer.fromJson<String>(json['id']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      descriptionAr: serializer.fromJson<String>(json['descriptionAr']),
      descriptionEn: serializer.fromJson<String>(json['descriptionEn']),
      levelAr: serializer.fromJson<String>(json['levelAr']),
      levelEn: serializer.fromJson<String>(json['levelEn']),
      durationWeeks: serializer.fromJson<int>(json['durationWeeks']),
      category: serializer.fromJson<int>(json['category']),
      type: serializer.fromJson<String>(json['type']),
      sourceProgramId: serializer.fromJson<String?>(json['sourceProgramId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'descriptionAr': serializer.toJson<String>(descriptionAr),
      'descriptionEn': serializer.toJson<String>(descriptionEn),
      'levelAr': serializer.toJson<String>(levelAr),
      'levelEn': serializer.toJson<String>(levelEn),
      'durationWeeks': serializer.toJson<int>(durationWeeks),
      'category': serializer.toJson<int>(category),
      'type': serializer.toJson<String>(type),
      'sourceProgramId': serializer.toJson<String?>(sourceProgramId),
    };
  }

  TrainingProgram copyWith({
    String? id,
    String? nameAr,
    String? nameEn,
    String? descriptionAr,
    String? descriptionEn,
    String? levelAr,
    String? levelEn,
    int? durationWeeks,
    int? category,
    String? type,
    Value<String?> sourceProgramId = const Value.absent(),
  }) => TrainingProgram(
    id: id ?? this.id,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    descriptionAr: descriptionAr ?? this.descriptionAr,
    descriptionEn: descriptionEn ?? this.descriptionEn,
    levelAr: levelAr ?? this.levelAr,
    levelEn: levelEn ?? this.levelEn,
    durationWeeks: durationWeeks ?? this.durationWeeks,
    category: category ?? this.category,
    type: type ?? this.type,
    sourceProgramId: sourceProgramId.present
        ? sourceProgramId.value
        : this.sourceProgramId,
  );
  TrainingProgram copyWithCompanion(TrainingProgramsCompanion data) {
    return TrainingProgram(
      id: data.id.present ? data.id.value : this.id,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      descriptionAr: data.descriptionAr.present
          ? data.descriptionAr.value
          : this.descriptionAr,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      levelAr: data.levelAr.present ? data.levelAr.value : this.levelAr,
      levelEn: data.levelEn.present ? data.levelEn.value : this.levelEn,
      durationWeeks: data.durationWeeks.present
          ? data.durationWeeks.value
          : this.durationWeeks,
      category: data.category.present ? data.category.value : this.category,
      type: data.type.present ? data.type.value : this.type,
      sourceProgramId: data.sourceProgramId.present
          ? data.sourceProgramId.value
          : this.sourceProgramId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingProgram(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('descriptionAr: $descriptionAr, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('levelAr: $levelAr, ')
          ..write('levelEn: $levelEn, ')
          ..write('durationWeeks: $durationWeeks, ')
          ..write('category: $category, ')
          ..write('type: $type, ')
          ..write('sourceProgramId: $sourceProgramId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameAr,
    nameEn,
    descriptionAr,
    descriptionEn,
    levelAr,
    levelEn,
    durationWeeks,
    category,
    type,
    sourceProgramId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingProgram &&
          other.id == this.id &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.descriptionAr == this.descriptionAr &&
          other.descriptionEn == this.descriptionEn &&
          other.levelAr == this.levelAr &&
          other.levelEn == this.levelEn &&
          other.durationWeeks == this.durationWeeks &&
          other.category == this.category &&
          other.type == this.type &&
          other.sourceProgramId == this.sourceProgramId);
}

class TrainingProgramsCompanion extends UpdateCompanion<TrainingProgram> {
  final Value<String> id;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> descriptionAr;
  final Value<String> descriptionEn;
  final Value<String> levelAr;
  final Value<String> levelEn;
  final Value<int> durationWeeks;
  final Value<int> category;
  final Value<String> type;
  final Value<String?> sourceProgramId;
  final Value<int> rowid;
  const TrainingProgramsCompanion({
    this.id = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.descriptionAr = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.levelAr = const Value.absent(),
    this.levelEn = const Value.absent(),
    this.durationWeeks = const Value.absent(),
    this.category = const Value.absent(),
    this.type = const Value.absent(),
    this.sourceProgramId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingProgramsCompanion.insert({
    required String id,
    required String nameAr,
    required String nameEn,
    required String descriptionAr,
    required String descriptionEn,
    required String levelAr,
    required String levelEn,
    required int durationWeeks,
    required int category,
    required String type,
    this.sourceProgramId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       descriptionAr = Value(descriptionAr),
       descriptionEn = Value(descriptionEn),
       levelAr = Value(levelAr),
       levelEn = Value(levelEn),
       durationWeeks = Value(durationWeeks),
       category = Value(category),
       type = Value(type);
  static Insertable<TrainingProgram> custom({
    Expression<String>? id,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? descriptionAr,
    Expression<String>? descriptionEn,
    Expression<String>? levelAr,
    Expression<String>? levelEn,
    Expression<int>? durationWeeks,
    Expression<int>? category,
    Expression<String>? type,
    Expression<String>? sourceProgramId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (descriptionAr != null) 'description_ar': descriptionAr,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (levelAr != null) 'level_ar': levelAr,
      if (levelEn != null) 'level_en': levelEn,
      if (durationWeeks != null) 'duration_weeks': durationWeeks,
      if (category != null) 'category': category,
      if (type != null) 'type': type,
      if (sourceProgramId != null) 'source_program_id': sourceProgramId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingProgramsCompanion copyWith({
    Value<String>? id,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? descriptionAr,
    Value<String>? descriptionEn,
    Value<String>? levelAr,
    Value<String>? levelEn,
    Value<int>? durationWeeks,
    Value<int>? category,
    Value<String>? type,
    Value<String?>? sourceProgramId,
    Value<int>? rowid,
  }) {
    return TrainingProgramsCompanion(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      levelAr: levelAr ?? this.levelAr,
      levelEn: levelEn ?? this.levelEn,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      category: category ?? this.category,
      type: type ?? this.type,
      sourceProgramId: sourceProgramId ?? this.sourceProgramId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (descriptionAr.present) {
      map['description_ar'] = Variable<String>(descriptionAr.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (levelAr.present) {
      map['level_ar'] = Variable<String>(levelAr.value);
    }
    if (levelEn.present) {
      map['level_en'] = Variable<String>(levelEn.value);
    }
    if (durationWeeks.present) {
      map['duration_weeks'] = Variable<int>(durationWeeks.value);
    }
    if (category.present) {
      map['category'] = Variable<int>(category.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (sourceProgramId.present) {
      map['source_program_id'] = Variable<String>(sourceProgramId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingProgramsCompanion(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('descriptionAr: $descriptionAr, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('levelAr: $levelAr, ')
          ..write('levelEn: $levelEn, ')
          ..write('durationWeeks: $durationWeeks, ')
          ..write('category: $category, ')
          ..write('type: $type, ')
          ..write('sourceProgramId: $sourceProgramId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgramExercisesTable extends ProgramExercises
    with TableInfo<$ProgramExercisesTable, ProgramExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<String> programId = GeneratedColumn<String>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES training_programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseOrderMeta = const VerificationMeta(
    'exerciseOrder',
  );
  @override
  late final GeneratedColumn<int> exerciseOrder = GeneratedColumn<int>(
    'exercise_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    exerciseId,
    exerciseOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('exercise_order')) {
      context.handle(
        _exerciseOrderMeta,
        exerciseOrder.isAcceptableOrUnknown(
          data['exercise_order']!,
          _exerciseOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      exerciseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_order'],
      )!,
    );
  }

  @override
  $ProgramExercisesTable createAlias(String alias) {
    return $ProgramExercisesTable(attachedDatabase, alias);
  }
}

class ProgramExercise extends DataClass implements Insertable<ProgramExercise> {
  final String id;
  final String programId;
  final String exerciseId;
  final int exerciseOrder;
  const ProgramExercise({
    required this.id,
    required this.programId,
    required this.exerciseId,
    required this.exerciseOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['program_id'] = Variable<String>(programId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['exercise_order'] = Variable<int>(exerciseOrder);
    return map;
  }

  ProgramExercisesCompanion toCompanion(bool nullToAbsent) {
    return ProgramExercisesCompanion(
      id: Value(id),
      programId: Value(programId),
      exerciseId: Value(exerciseId),
      exerciseOrder: Value(exerciseOrder),
    );
  }

  factory ProgramExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramExercise(
      id: serializer.fromJson<String>(json['id']),
      programId: serializer.fromJson<String>(json['programId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      exerciseOrder: serializer.fromJson<int>(json['exerciseOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'programId': serializer.toJson<String>(programId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'exerciseOrder': serializer.toJson<int>(exerciseOrder),
    };
  }

  ProgramExercise copyWith({
    String? id,
    String? programId,
    String? exerciseId,
    int? exerciseOrder,
  }) => ProgramExercise(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    exerciseId: exerciseId ?? this.exerciseId,
    exerciseOrder: exerciseOrder ?? this.exerciseOrder,
  );
  ProgramExercise copyWithCompanion(ProgramExercisesCompanion data) {
    return ProgramExercise(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      exerciseOrder: data.exerciseOrder.present
          ? data.exerciseOrder.value
          : this.exerciseOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramExercise(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseOrder: $exerciseOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, programId, exerciseId, exerciseOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramExercise &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseOrder == this.exerciseOrder);
}

class ProgramExercisesCompanion extends UpdateCompanion<ProgramExercise> {
  final Value<String> id;
  final Value<String> programId;
  final Value<String> exerciseId;
  final Value<int> exerciseOrder;
  final Value<int> rowid;
  const ProgramExercisesCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgramExercisesCompanion.insert({
    required String id,
    required String programId,
    required String exerciseId,
    required int exerciseOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       programId = Value(programId),
       exerciseId = Value(exerciseId),
       exerciseOrder = Value(exerciseOrder);
  static Insertable<ProgramExercise> custom({
    Expression<String>? id,
    Expression<String>? programId,
    Expression<String>? exerciseId,
    Expression<int>? exerciseOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseOrder != null) 'exercise_order': exerciseOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgramExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? programId,
    Value<String>? exerciseId,
    Value<int>? exerciseOrder,
    Value<int>? rowid,
  }) {
    return ProgramExercisesCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<String>(programId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseOrder.present) {
      map['exercise_order'] = Variable<int>(exerciseOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramExercisesCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgramSetsTable extends ProgramSets
    with TableInfo<$ProgramSetsTable, ProgramSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programExerciseIdMeta = const VerificationMeta(
    'programExerciseId',
  );
  @override
  late final GeneratedColumn<String> programExerciseId =
      GeneratedColumn<String>(
        'program_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES program_exercises (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<int> setNumber = GeneratedColumn<int>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (set_number > 0)',
  );
  static const VerificationMeta _targetWeightMeta = const VerificationMeta(
    'targetWeight',
  );
  @override
  late final GeneratedColumn<double> targetWeight = GeneratedColumn<double>(
    'target_weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (target_weight >= 0)',
  );
  static const VerificationMeta _targetRepsMeta = const VerificationMeta(
    'targetReps',
  );
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
    'target_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (target_reps >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programExerciseId,
    setNumber,
    targetWeight,
    targetReps,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('program_exercise_id')) {
      context.handle(
        _programExerciseIdMeta,
        programExerciseId.isAcceptableOrUnknown(
          data['program_exercise_id']!,
          _programExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_programExerciseIdMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    if (data.containsKey('target_weight')) {
      context.handle(
        _targetWeightMeta,
        targetWeight.isAcceptableOrUnknown(
          data['target_weight']!,
          _targetWeightMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetWeightMeta);
    }
    if (data.containsKey('target_reps')) {
      context.handle(
        _targetRepsMeta,
        targetReps.isAcceptableOrUnknown(data['target_reps']!, _targetRepsMeta),
      );
    } else if (isInserting) {
      context.missing(_targetRepsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramSet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      programExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_exercise_id'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_number'],
      )!,
      targetWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_weight'],
      )!,
      targetReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_reps'],
      )!,
    );
  }

  @override
  $ProgramSetsTable createAlias(String alias) {
    return $ProgramSetsTable(attachedDatabase, alias);
  }
}

class ProgramSet extends DataClass implements Insertable<ProgramSet> {
  final String id;
  final String programExerciseId;
  final int setNumber;
  final double targetWeight;
  final int targetReps;
  const ProgramSet({
    required this.id,
    required this.programExerciseId,
    required this.setNumber,
    required this.targetWeight,
    required this.targetReps,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['program_exercise_id'] = Variable<String>(programExerciseId);
    map['set_number'] = Variable<int>(setNumber);
    map['target_weight'] = Variable<double>(targetWeight);
    map['target_reps'] = Variable<int>(targetReps);
    return map;
  }

  ProgramSetsCompanion toCompanion(bool nullToAbsent) {
    return ProgramSetsCompanion(
      id: Value(id),
      programExerciseId: Value(programExerciseId),
      setNumber: Value(setNumber),
      targetWeight: Value(targetWeight),
      targetReps: Value(targetReps),
    );
  }

  factory ProgramSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramSet(
      id: serializer.fromJson<String>(json['id']),
      programExerciseId: serializer.fromJson<String>(json['programExerciseId']),
      setNumber: serializer.fromJson<int>(json['setNumber']),
      targetWeight: serializer.fromJson<double>(json['targetWeight']),
      targetReps: serializer.fromJson<int>(json['targetReps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'programExerciseId': serializer.toJson<String>(programExerciseId),
      'setNumber': serializer.toJson<int>(setNumber),
      'targetWeight': serializer.toJson<double>(targetWeight),
      'targetReps': serializer.toJson<int>(targetReps),
    };
  }

  ProgramSet copyWith({
    String? id,
    String? programExerciseId,
    int? setNumber,
    double? targetWeight,
    int? targetReps,
  }) => ProgramSet(
    id: id ?? this.id,
    programExerciseId: programExerciseId ?? this.programExerciseId,
    setNumber: setNumber ?? this.setNumber,
    targetWeight: targetWeight ?? this.targetWeight,
    targetReps: targetReps ?? this.targetReps,
  );
  ProgramSet copyWithCompanion(ProgramSetsCompanion data) {
    return ProgramSet(
      id: data.id.present ? data.id.value : this.id,
      programExerciseId: data.programExerciseId.present
          ? data.programExerciseId.value
          : this.programExerciseId,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      targetWeight: data.targetWeight.present
          ? data.targetWeight.value
          : this.targetWeight,
      targetReps: data.targetReps.present
          ? data.targetReps.value
          : this.targetReps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramSet(')
          ..write('id: $id, ')
          ..write('programExerciseId: $programExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('targetWeight: $targetWeight, ')
          ..write('targetReps: $targetReps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, programExerciseId, setNumber, targetWeight, targetReps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramSet &&
          other.id == this.id &&
          other.programExerciseId == this.programExerciseId &&
          other.setNumber == this.setNumber &&
          other.targetWeight == this.targetWeight &&
          other.targetReps == this.targetReps);
}

class ProgramSetsCompanion extends UpdateCompanion<ProgramSet> {
  final Value<String> id;
  final Value<String> programExerciseId;
  final Value<int> setNumber;
  final Value<double> targetWeight;
  final Value<int> targetReps;
  final Value<int> rowid;
  const ProgramSetsCompanion({
    this.id = const Value.absent(),
    this.programExerciseId = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.targetWeight = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgramSetsCompanion.insert({
    required String id,
    required String programExerciseId,
    required int setNumber,
    required double targetWeight,
    required int targetReps,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       programExerciseId = Value(programExerciseId),
       setNumber = Value(setNumber),
       targetWeight = Value(targetWeight),
       targetReps = Value(targetReps);
  static Insertable<ProgramSet> custom({
    Expression<String>? id,
    Expression<String>? programExerciseId,
    Expression<int>? setNumber,
    Expression<double>? targetWeight,
    Expression<int>? targetReps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programExerciseId != null) 'program_exercise_id': programExerciseId,
      if (setNumber != null) 'set_number': setNumber,
      if (targetWeight != null) 'target_weight': targetWeight,
      if (targetReps != null) 'target_reps': targetReps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgramSetsCompanion copyWith({
    Value<String>? id,
    Value<String>? programExerciseId,
    Value<int>? setNumber,
    Value<double>? targetWeight,
    Value<int>? targetReps,
    Value<int>? rowid,
  }) {
    return ProgramSetsCompanion(
      id: id ?? this.id,
      programExerciseId: programExerciseId ?? this.programExerciseId,
      setNumber: setNumber ?? this.setNumber,
      targetWeight: targetWeight ?? this.targetWeight,
      targetReps: targetReps ?? this.targetReps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (programExerciseId.present) {
      map['program_exercise_id'] = Variable<String>(programExerciseId.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<int>(setNumber.value);
    }
    if (targetWeight.present) {
      map['target_weight'] = Variable<double>(targetWeight.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramSetsCompanion(')
          ..write('id: $id, ')
          ..write('programExerciseId: $programExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('targetWeight: $targetWeight, ')
          ..write('targetReps: $targetReps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingCycleTable extends TrainingCycle
    with TableInfo<$TrainingCycleTable, TrainingCycleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingCycleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetDaysMeta = const VerificationMeta(
    'targetDays',
  );
  @override
  late final GeneratedColumn<int> targetDays = GeneratedColumn<int>(
    'target_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 28 CHECK (target_days > 0)',
    defaultValue: const CustomExpression('28'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, startDate, targetDays];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_cycle';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingCycleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('target_days')) {
      context.handle(
        _targetDaysMeta,
        targetDays.isAcceptableOrUnknown(data['target_days']!, _targetDaysMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrainingCycleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingCycleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      targetDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_days'],
      )!,
    );
  }

  @override
  $TrainingCycleTable createAlias(String alias) {
    return $TrainingCycleTable(attachedDatabase, alias);
  }
}

class TrainingCycleData extends DataClass
    implements Insertable<TrainingCycleData> {
  final int id;
  final DateTime startDate;
  final int targetDays;
  const TrainingCycleData({
    required this.id,
    required this.startDate,
    required this.targetDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    map['target_days'] = Variable<int>(targetDays);
    return map;
  }

  TrainingCycleCompanion toCompanion(bool nullToAbsent) {
    return TrainingCycleCompanion(
      id: Value(id),
      startDate: Value(startDate),
      targetDays: Value(targetDays),
    );
  }

  factory TrainingCycleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingCycleData(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      targetDays: serializer.fromJson<int>(json['targetDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'targetDays': serializer.toJson<int>(targetDays),
    };
  }

  TrainingCycleData copyWith({int? id, DateTime? startDate, int? targetDays}) =>
      TrainingCycleData(
        id: id ?? this.id,
        startDate: startDate ?? this.startDate,
        targetDays: targetDays ?? this.targetDays,
      );
  TrainingCycleData copyWithCompanion(TrainingCycleCompanion data) {
    return TrainingCycleData(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      targetDays: data.targetDays.present
          ? data.targetDays.value
          : this.targetDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingCycleData(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('targetDays: $targetDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startDate, targetDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingCycleData &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.targetDays == this.targetDays);
}

class TrainingCycleCompanion extends UpdateCompanion<TrainingCycleData> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<int> targetDays;
  const TrainingCycleCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.targetDays = const Value.absent(),
  });
  TrainingCycleCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    this.targetDays = const Value.absent(),
  }) : startDate = Value(startDate);
  static Insertable<TrainingCycleData> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<int>? targetDays,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (targetDays != null) 'target_days': targetDays,
    });
  }

  TrainingCycleCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startDate,
    Value<int>? targetDays,
  }) {
    return TrainingCycleCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      targetDays: targetDays ?? this.targetDays,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (targetDays.present) {
      map['target_days'] = Variable<int>(targetDays.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingCycleCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('targetDays: $targetDays')
          ..write(')'))
        .toString();
  }
}

class $ActiveWorkoutSessionsTable extends ActiveWorkoutSessions
    with TableInfo<$ActiveWorkoutSessionsTable, ActiveWorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveWorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programNameMeta = const VerificationMeta(
    'programName',
  );
  @override
  late final GeneratedColumn<String> programName = GeneratedColumn<String>(
    'program_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseDayIdMeta = const VerificationMeta(
    'courseDayId',
  );
  @override
  late final GeneratedColumn<String> courseDayId = GeneratedColumn<String>(
    'course_day_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    programName,
    courseId,
    courseDayId,
    startTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveWorkoutSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('program_name')) {
      context.handle(
        _programNameMeta,
        programName.isAcceptableOrUnknown(
          data['program_name']!,
          _programNameMeta,
        ),
      );
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    }
    if (data.containsKey('course_day_id')) {
      context.handle(
        _courseDayIdMeta,
        courseDayId.isAcceptableOrUnknown(
          data['course_day_id']!,
          _courseDayIdMeta,
        ),
      );
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveWorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveWorkoutSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      programName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_name'],
      ),
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      ),
      courseDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_day_id'],
      ),
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
    );
  }

  @override
  $ActiveWorkoutSessionsTable createAlias(String alias) {
    return $ActiveWorkoutSessionsTable(attachedDatabase, alias);
  }
}

class ActiveWorkoutSession extends DataClass
    implements Insertable<ActiveWorkoutSession> {
  final String id;
  final String type;
  final String? programName;
  final String? courseId;
  final String? courseDayId;
  final DateTime startTime;
  const ActiveWorkoutSession({
    required this.id,
    required this.type,
    this.programName,
    this.courseId,
    this.courseDayId,
    required this.startTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || programName != null) {
      map['program_name'] = Variable<String>(programName);
    }
    if (!nullToAbsent || courseId != null) {
      map['course_id'] = Variable<String>(courseId);
    }
    if (!nullToAbsent || courseDayId != null) {
      map['course_day_id'] = Variable<String>(courseDayId);
    }
    map['start_time'] = Variable<DateTime>(startTime);
    return map;
  }

  ActiveWorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return ActiveWorkoutSessionsCompanion(
      id: Value(id),
      type: Value(type),
      programName: programName == null && nullToAbsent
          ? const Value.absent()
          : Value(programName),
      courseId: courseId == null && nullToAbsent
          ? const Value.absent()
          : Value(courseId),
      courseDayId: courseDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(courseDayId),
      startTime: Value(startTime),
    );
  }

  factory ActiveWorkoutSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveWorkoutSession(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      programName: serializer.fromJson<String?>(json['programName']),
      courseId: serializer.fromJson<String?>(json['courseId']),
      courseDayId: serializer.fromJson<String?>(json['courseDayId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'programName': serializer.toJson<String?>(programName),
      'courseId': serializer.toJson<String?>(courseId),
      'courseDayId': serializer.toJson<String?>(courseDayId),
      'startTime': serializer.toJson<DateTime>(startTime),
    };
  }

  ActiveWorkoutSession copyWith({
    String? id,
    String? type,
    Value<String?> programName = const Value.absent(),
    Value<String?> courseId = const Value.absent(),
    Value<String?> courseDayId = const Value.absent(),
    DateTime? startTime,
  }) => ActiveWorkoutSession(
    id: id ?? this.id,
    type: type ?? this.type,
    programName: programName.present ? programName.value : this.programName,
    courseId: courseId.present ? courseId.value : this.courseId,
    courseDayId: courseDayId.present ? courseDayId.value : this.courseDayId,
    startTime: startTime ?? this.startTime,
  );
  ActiveWorkoutSession copyWithCompanion(ActiveWorkoutSessionsCompanion data) {
    return ActiveWorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      programName: data.programName.present
          ? data.programName.value
          : this.programName,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      courseDayId: data.courseDayId.present
          ? data.courseDayId.value
          : this.courseDayId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutSession(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('programName: $programName, ')
          ..write('courseId: $courseId, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('startTime: $startTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, type, programName, courseId, courseDayId, startTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveWorkoutSession &&
          other.id == this.id &&
          other.type == this.type &&
          other.programName == this.programName &&
          other.courseId == this.courseId &&
          other.courseDayId == this.courseDayId &&
          other.startTime == this.startTime);
}

class ActiveWorkoutSessionsCompanion
    extends UpdateCompanion<ActiveWorkoutSession> {
  final Value<String> id;
  final Value<String> type;
  final Value<String?> programName;
  final Value<String?> courseId;
  final Value<String?> courseDayId;
  final Value<DateTime> startTime;
  final Value<int> rowid;
  const ActiveWorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.programName = const Value.absent(),
    this.courseId = const Value.absent(),
    this.courseDayId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActiveWorkoutSessionsCompanion.insert({
    required String id,
    required String type,
    this.programName = const Value.absent(),
    this.courseId = const Value.absent(),
    this.courseDayId = const Value.absent(),
    required DateTime startTime,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       startTime = Value(startTime);
  static Insertable<ActiveWorkoutSession> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? programName,
    Expression<String>? courseId,
    Expression<String>? courseDayId,
    Expression<DateTime>? startTime,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (programName != null) 'program_name': programName,
      if (courseId != null) 'course_id': courseId,
      if (courseDayId != null) 'course_day_id': courseDayId,
      if (startTime != null) 'start_time': startTime,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActiveWorkoutSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String?>? programName,
    Value<String?>? courseId,
    Value<String?>? courseDayId,
    Value<DateTime>? startTime,
    Value<int>? rowid,
  }) {
    return ActiveWorkoutSessionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      programName: programName ?? this.programName,
      courseId: courseId ?? this.courseId,
      courseDayId: courseDayId ?? this.courseDayId,
      startTime: startTime ?? this.startTime,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (programName.present) {
      map['program_name'] = Variable<String>(programName.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (courseDayId.present) {
      map['course_day_id'] = Variable<String>(courseDayId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('programName: $programName, ')
          ..write('courseId: $courseId, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('startTime: $startTime, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveWorkoutExercisesTable extends ActiveWorkoutExercises
    with TableInfo<$ActiveWorkoutExercisesTable, ActiveWorkoutExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveWorkoutExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES active_workout_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseDataMeta = const VerificationMeta(
    'exerciseData',
  );
  @override
  late final GeneratedColumn<String> exerciseData = GeneratedColumn<String>(
    'exercise_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseOrderMeta = const VerificationMeta(
    'exerciseOrder',
  );
  @override
  late final GeneratedColumn<int> exerciseOrder = GeneratedColumn<int>(
    'exercise_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    exerciseData,
    exerciseOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_workout_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveWorkoutExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_data')) {
      context.handle(
        _exerciseDataMeta,
        exerciseData.isAcceptableOrUnknown(
          data['exercise_data']!,
          _exerciseDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseDataMeta);
    }
    if (data.containsKey('exercise_order')) {
      context.handle(
        _exerciseOrderMeta,
        exerciseOrder.isAcceptableOrUnknown(
          data['exercise_order']!,
          _exerciseOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveWorkoutExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveWorkoutExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_data'],
      )!,
      exerciseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_order'],
      )!,
    );
  }

  @override
  $ActiveWorkoutExercisesTable createAlias(String alias) {
    return $ActiveWorkoutExercisesTable(attachedDatabase, alias);
  }
}

class ActiveWorkoutExercise extends DataClass
    implements Insertable<ActiveWorkoutExercise> {
  final String id;
  final String sessionId;
  final String exerciseData;
  final int exerciseOrder;
  const ActiveWorkoutExercise({
    required this.id,
    required this.sessionId,
    required this.exerciseData,
    required this.exerciseOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_data'] = Variable<String>(exerciseData);
    map['exercise_order'] = Variable<int>(exerciseOrder);
    return map;
  }

  ActiveWorkoutExercisesCompanion toCompanion(bool nullToAbsent) {
    return ActiveWorkoutExercisesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseData: Value(exerciseData),
      exerciseOrder: Value(exerciseOrder),
    );
  }

  factory ActiveWorkoutExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveWorkoutExercise(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseData: serializer.fromJson<String>(json['exerciseData']),
      exerciseOrder: serializer.fromJson<int>(json['exerciseOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseData': serializer.toJson<String>(exerciseData),
      'exerciseOrder': serializer.toJson<int>(exerciseOrder),
    };
  }

  ActiveWorkoutExercise copyWith({
    String? id,
    String? sessionId,
    String? exerciseData,
    int? exerciseOrder,
  }) => ActiveWorkoutExercise(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseData: exerciseData ?? this.exerciseData,
    exerciseOrder: exerciseOrder ?? this.exerciseOrder,
  );
  ActiveWorkoutExercise copyWithCompanion(
    ActiveWorkoutExercisesCompanion data,
  ) {
    return ActiveWorkoutExercise(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseData: data.exerciseData.present
          ? data.exerciseData.value
          : this.exerciseData,
      exerciseOrder: data.exerciseOrder.present
          ? data.exerciseOrder.value
          : this.exerciseOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutExercise(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseData: $exerciseData, ')
          ..write('exerciseOrder: $exerciseOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sessionId, exerciseData, exerciseOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveWorkoutExercise &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseData == this.exerciseData &&
          other.exerciseOrder == this.exerciseOrder);
}

class ActiveWorkoutExercisesCompanion
    extends UpdateCompanion<ActiveWorkoutExercise> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseData;
  final Value<int> exerciseOrder;
  final Value<int> rowid;
  const ActiveWorkoutExercisesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseData = const Value.absent(),
    this.exerciseOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActiveWorkoutExercisesCompanion.insert({
    required String id,
    required String sessionId,
    required String exerciseData,
    required int exerciseOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       exerciseData = Value(exerciseData),
       exerciseOrder = Value(exerciseOrder);
  static Insertable<ActiveWorkoutExercise> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseData,
    Expression<int>? exerciseOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseData != null) 'exercise_data': exerciseData,
      if (exerciseOrder != null) 'exercise_order': exerciseOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActiveWorkoutExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseData,
    Value<int>? exerciseOrder,
    Value<int>? rowid,
  }) {
    return ActiveWorkoutExercisesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseData: exerciseData ?? this.exerciseData,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseData.present) {
      map['exercise_data'] = Variable<String>(exerciseData.value);
    }
    if (exerciseOrder.present) {
      map['exercise_order'] = Variable<int>(exerciseOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutExercisesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseData: $exerciseData, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveWorkoutSetsTable extends ActiveWorkoutSets
    with TableInfo<$ActiveWorkoutSetsTable, ActiveWorkoutSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveWorkoutSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutExerciseIdMeta = const VerificationMeta(
    'workoutExerciseId',
  );
  @override
  late final GeneratedColumn<String> workoutExerciseId =
      GeneratedColumn<String>(
        'workout_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES active_workout_exercises (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<int> setNumber = GeneratedColumn<int>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (set_number > 0)',
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (weight >= 0)',
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (reps >= 0)',
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutExerciseId,
    setNumber,
    weight,
    reps,
    isCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_workout_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveWorkoutSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_exercise_id')) {
      context.handle(
        _workoutExerciseIdMeta,
        workoutExerciseId.isAcceptableOrUnknown(
          data['workout_exercise_id']!,
          _workoutExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutExerciseIdMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveWorkoutSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveWorkoutSet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workoutExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_exercise_id'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_number'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
    );
  }

  @override
  $ActiveWorkoutSetsTable createAlias(String alias) {
    return $ActiveWorkoutSetsTable(attachedDatabase, alias);
  }
}

class ActiveWorkoutSet extends DataClass
    implements Insertable<ActiveWorkoutSet> {
  final String id;
  final String workoutExerciseId;
  final int setNumber;
  final double weight;
  final int reps;
  final bool isCompleted;
  const ActiveWorkoutSet({
    required this.id,
    required this.workoutExerciseId,
    required this.setNumber,
    required this.weight,
    required this.reps,
    required this.isCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_exercise_id'] = Variable<String>(workoutExerciseId);
    map['set_number'] = Variable<int>(setNumber);
    map['weight'] = Variable<double>(weight);
    map['reps'] = Variable<int>(reps);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  ActiveWorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return ActiveWorkoutSetsCompanion(
      id: Value(id),
      workoutExerciseId: Value(workoutExerciseId),
      setNumber: Value(setNumber),
      weight: Value(weight),
      reps: Value(reps),
      isCompleted: Value(isCompleted),
    );
  }

  factory ActiveWorkoutSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveWorkoutSet(
      id: serializer.fromJson<String>(json['id']),
      workoutExerciseId: serializer.fromJson<String>(json['workoutExerciseId']),
      setNumber: serializer.fromJson<int>(json['setNumber']),
      weight: serializer.fromJson<double>(json['weight']),
      reps: serializer.fromJson<int>(json['reps']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutExerciseId': serializer.toJson<String>(workoutExerciseId),
      'setNumber': serializer.toJson<int>(setNumber),
      'weight': serializer.toJson<double>(weight),
      'reps': serializer.toJson<int>(reps),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  ActiveWorkoutSet copyWith({
    String? id,
    String? workoutExerciseId,
    int? setNumber,
    double? weight,
    int? reps,
    bool? isCompleted,
  }) => ActiveWorkoutSet(
    id: id ?? this.id,
    workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
    setNumber: setNumber ?? this.setNumber,
    weight: weight ?? this.weight,
    reps: reps ?? this.reps,
    isCompleted: isCompleted ?? this.isCompleted,
  );
  ActiveWorkoutSet copyWithCompanion(ActiveWorkoutSetsCompanion data) {
    return ActiveWorkoutSet(
      id: data.id.present ? data.id.value : this.id,
      workoutExerciseId: data.workoutExerciseId.present
          ? data.workoutExerciseId.value
          : this.workoutExerciseId,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      weight: data.weight.present ? data.weight.value : this.weight,
      reps: data.reps.present ? data.reps.value : this.reps,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutSet(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weight: $weight, ')
          ..write('reps: $reps, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, workoutExerciseId, setNumber, weight, reps, isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveWorkoutSet &&
          other.id == this.id &&
          other.workoutExerciseId == this.workoutExerciseId &&
          other.setNumber == this.setNumber &&
          other.weight == this.weight &&
          other.reps == this.reps &&
          other.isCompleted == this.isCompleted);
}

class ActiveWorkoutSetsCompanion extends UpdateCompanion<ActiveWorkoutSet> {
  final Value<String> id;
  final Value<String> workoutExerciseId;
  final Value<int> setNumber;
  final Value<double> weight;
  final Value<int> reps;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const ActiveWorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.workoutExerciseId = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.weight = const Value.absent(),
    this.reps = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActiveWorkoutSetsCompanion.insert({
    required String id,
    required String workoutExerciseId,
    required int setNumber,
    required double weight,
    required int reps,
    required bool isCompleted,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workoutExerciseId = Value(workoutExerciseId),
       setNumber = Value(setNumber),
       weight = Value(weight),
       reps = Value(reps),
       isCompleted = Value(isCompleted);
  static Insertable<ActiveWorkoutSet> custom({
    Expression<String>? id,
    Expression<String>? workoutExerciseId,
    Expression<int>? setNumber,
    Expression<double>? weight,
    Expression<int>? reps,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutExerciseId != null) 'workout_exercise_id': workoutExerciseId,
      if (setNumber != null) 'set_number': setNumber,
      if (weight != null) 'weight': weight,
      if (reps != null) 'reps': reps,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActiveWorkoutSetsCompanion copyWith({
    Value<String>? id,
    Value<String>? workoutExerciseId,
    Value<int>? setNumber,
    Value<double>? weight,
    Value<int>? reps,
    Value<bool>? isCompleted,
    Value<int>? rowid,
  }) {
    return ActiveWorkoutSetsCompanion(
      id: id ?? this.id,
      workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
      setNumber: setNumber ?? this.setNumber,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutExerciseId.present) {
      map['workout_exercise_id'] = Variable<String>(workoutExerciseId.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<int>(setNumber.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveWorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weight: $weight, ')
          ..write('reps: $reps, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<double> height = GeneratedColumn<double>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fitnessGoalMeta = const VerificationMeta(
    'fitnessGoal',
  );
  @override
  late final GeneratedColumn<String> fitnessGoal = GeneratedColumn<String>(
    'fitness_goal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarPathMeta = const VerificationMeta(
    'avatarPath',
  );
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
    'avatar_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    email,
    age,
    weight,
    height,
    fitnessGoal,
    gender,
    avatarPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('fitness_goal')) {
      context.handle(
        _fitnessGoalMeta,
        fitnessGoal.isAcceptableOrUnknown(
          data['fitness_goal']!,
          _fitnessGoalMeta,
        ),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
        _avatarPathMeta,
        avatarPath.isAcceptableOrUnknown(data['avatar_path']!, _avatarPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height'],
      ),
      fitnessGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitness_goal'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      avatarPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final String id;
  final String name;
  final String? email;
  final int? age;
  final double? weight;
  final double? height;
  final String? fitnessGoal;
  final String? gender;
  final String? avatarPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfile({
    required this.id,
    required this.name,
    this.email,
    this.age,
    this.weight,
    this.height,
    this.fitnessGoal,
    this.gender,
    this.avatarPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || weight != null) {
      map['weight'] = Variable<double>(weight);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<double>(height);
    }
    if (!nullToAbsent || fitnessGoal != null) {
      map['fitness_goal'] = Variable<String>(fitnessGoal);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      name: Value(name),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      weight: weight == null && nullToAbsent
          ? const Value.absent()
          : Value(weight),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      fitnessGoal: fitnessGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(fitnessGoal),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String?>(json['email']),
      age: serializer.fromJson<int?>(json['age']),
      weight: serializer.fromJson<double?>(json['weight']),
      height: serializer.fromJson<double?>(json['height']),
      fitnessGoal: serializer.fromJson<String?>(json['fitnessGoal']),
      gender: serializer.fromJson<String?>(json['gender']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String?>(email),
      'age': serializer.toJson<int?>(age),
      'weight': serializer.toJson<double?>(weight),
      'height': serializer.toJson<double?>(height),
      'fitnessGoal': serializer.toJson<String?>(fitnessGoal),
      'gender': serializer.toJson<String?>(gender),
      'avatarPath': serializer.toJson<String?>(avatarPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith({
    String? id,
    String? name,
    Value<String?> email = const Value.absent(),
    Value<int?> age = const Value.absent(),
    Value<double?> weight = const Value.absent(),
    Value<double?> height = const Value.absent(),
    Value<String?> fitnessGoal = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<String?> avatarPath = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email.present ? email.value : this.email,
    age: age.present ? age.value : this.age,
    weight: weight.present ? weight.value : this.weight,
    height: height.present ? height.value : this.height,
    fitnessGoal: fitnessGoal.present ? fitnessGoal.value : this.fitnessGoal,
    gender: gender.present ? gender.value : this.gender,
    avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      age: data.age.present ? data.age.value : this.age,
      weight: data.weight.present ? data.weight.value : this.weight,
      height: data.height.present ? data.height.value : this.height,
      fitnessGoal: data.fitnessGoal.present
          ? data.fitnessGoal.value
          : this.fitnessGoal,
      gender: data.gender.present ? data.gender.value : this.gender,
      avatarPath: data.avatarPath.present
          ? data.avatarPath.value
          : this.avatarPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('age: $age, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('fitnessGoal: $fitnessGoal, ')
          ..write('gender: $gender, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    email,
    age,
    weight,
    height,
    fitnessGoal,
    gender,
    avatarPath,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.email == this.email &&
          other.age == this.age &&
          other.weight == this.weight &&
          other.height == this.height &&
          other.fitnessGoal == this.fitnessGoal &&
          other.gender == this.gender &&
          other.avatarPath == this.avatarPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> email;
  final Value<int?> age;
  final Value<double?> weight;
  final Value<double?> height;
  final Value<String?> fitnessGoal;
  final Value<String?> gender;
  final Value<String?> avatarPath;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.age = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.fitnessGoal = const Value.absent(),
    this.gender = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required String id,
    required String name,
    this.email = const Value.absent(),
    this.age = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.fitnessGoal = const Value.absent(),
    this.gender = const Value.absent(),
    this.avatarPath = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserProfile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? email,
    Expression<int>? age,
    Expression<double>? weight,
    Expression<double>? height,
    Expression<String>? fitnessGoal,
    Expression<String>? gender,
    Expression<String>? avatarPath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (age != null) 'age': age,
      if (weight != null) 'weight': weight,
      if (height != null) 'height': height,
      if (fitnessGoal != null) 'fitness_goal': fitnessGoal,
      if (gender != null) 'gender': gender,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? email,
    Value<int?>? age,
    Value<double?>? weight,
    Value<double?>? height,
    Value<String?>? fitnessGoal,
    Value<String?>? gender,
    Value<String?>? avatarPath,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      gender: gender ?? this.gender,
      avatarPath: avatarPath ?? this.avatarPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (height.present) {
      map['height'] = Variable<double>(height.value);
    }
    if (fitnessGoal.present) {
      map['fitness_goal'] = Variable<String>(fitnessGoal.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('age: $age, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('fitnessGoal: $fitnessGoal, ')
          ..write('gender: $gender, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingCoursesTable extends TrainingCourses
    with TableInfo<$TrainingCoursesTable, TrainingCourse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingCoursesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationDaysMeta = const VerificationMeta(
    'durationDays',
  );
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
    'duration_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (duration_days > 0)',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    durationDays,
    status,
    createdAt,
    startedAt,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_courses';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingCourse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('duration_days')) {
      context.handle(
        _durationDaysMeta,
        durationDays.isAcceptableOrUnknown(
          data['duration_days']!,
          _durationDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationDaysMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrainingCourse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingCourse(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      durationDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_days'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $TrainingCoursesTable createAlias(String alias) {
    return $TrainingCoursesTable(attachedDatabase, alias);
  }
}

class TrainingCourse extends DataClass implements Insertable<TrainingCourse> {
  final String id;
  final String name;
  final int durationDays;
  final String status;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  const TrainingCourse({
    required this.id,
    required this.name,
    required this.durationDays,
    required this.status,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['duration_days'] = Variable<int>(durationDays);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  TrainingCoursesCompanion toCompanion(bool nullToAbsent) {
    return TrainingCoursesCompanion(
      id: Value(id),
      name: Value(name),
      durationDays: Value(durationDays),
      status: Value(status),
      createdAt: Value(createdAt),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory TrainingCourse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingCourse(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      durationDays: serializer.fromJson<int>(json['durationDays']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'durationDays': serializer.toJson<int>(durationDays),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  TrainingCourse copyWith({
    String? id,
    String? name,
    int? durationDays,
    String? status,
    DateTime? createdAt,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
  }) => TrainingCourse(
    id: id ?? this.id,
    name: name ?? this.name,
    durationDays: durationDays ?? this.durationDays,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  TrainingCourse copyWithCompanion(TrainingCoursesCompanion data) {
    return TrainingCourse(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingCourse(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('durationDays: $durationDays, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    durationDays,
    status,
    createdAt,
    startedAt,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingCourse &&
          other.id == this.id &&
          other.name == this.name &&
          other.durationDays == this.durationDays &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt);
}

class TrainingCoursesCompanion extends UpdateCompanion<TrainingCourse> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> durationDays;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const TrainingCoursesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingCoursesCompanion.insert({
    required String id,
    required String name,
    required int durationDays,
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       durationDays = Value(durationDays),
       createdAt = Value(createdAt);
  static Insertable<TrainingCourse> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? durationDays,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (durationDays != null) 'duration_days': durationDays,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingCoursesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? durationDays,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return TrainingCoursesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      durationDays: durationDays ?? this.durationDays,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingCoursesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('durationDays: $durationDays, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CourseDaysTable extends CourseDays
    with TableInfo<$CourseDaysTable, CourseDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES training_courses (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayOrderMeta = const VerificationMeta(
    'dayOrder',
  );
  @override
  late final GeneratedColumn<int> dayOrder = GeneratedColumn<int>(
    'day_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (day_order > 0)',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRestDayMeta = const VerificationMeta(
    'isRestDay',
  );
  @override
  late final GeneratedColumn<bool> isRestDay = GeneratedColumn<bool>(
    'is_rest_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rest_day" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseId,
    dayOrder,
    name,
    isRestDay,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('day_order')) {
      context.handle(
        _dayOrderMeta,
        dayOrder.isAcceptableOrUnknown(data['day_order']!, _dayOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_dayOrderMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_rest_day')) {
      context.handle(
        _isRestDayMeta,
        isRestDay.isAcceptableOrUnknown(data['is_rest_day']!, _isRestDayMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {courseId, dayOrder},
  ];
  @override
  CourseDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseDay(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      )!,
      dayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_order'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isRestDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rest_day'],
      )!,
    );
  }

  @override
  $CourseDaysTable createAlias(String alias) {
    return $CourseDaysTable(attachedDatabase, alias);
  }
}

class CourseDay extends DataClass implements Insertable<CourseDay> {
  final String id;
  final String courseId;
  final int dayOrder;
  final String name;
  final bool isRestDay;
  const CourseDay({
    required this.id,
    required this.courseId,
    required this.dayOrder,
    required this.name,
    required this.isRestDay,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_id'] = Variable<String>(courseId);
    map['day_order'] = Variable<int>(dayOrder);
    map['name'] = Variable<String>(name);
    map['is_rest_day'] = Variable<bool>(isRestDay);
    return map;
  }

  CourseDaysCompanion toCompanion(bool nullToAbsent) {
    return CourseDaysCompanion(
      id: Value(id),
      courseId: Value(courseId),
      dayOrder: Value(dayOrder),
      name: Value(name),
      isRestDay: Value(isRestDay),
    );
  }

  factory CourseDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseDay(
      id: serializer.fromJson<String>(json['id']),
      courseId: serializer.fromJson<String>(json['courseId']),
      dayOrder: serializer.fromJson<int>(json['dayOrder']),
      name: serializer.fromJson<String>(json['name']),
      isRestDay: serializer.fromJson<bool>(json['isRestDay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'courseId': serializer.toJson<String>(courseId),
      'dayOrder': serializer.toJson<int>(dayOrder),
      'name': serializer.toJson<String>(name),
      'isRestDay': serializer.toJson<bool>(isRestDay),
    };
  }

  CourseDay copyWith({
    String? id,
    String? courseId,
    int? dayOrder,
    String? name,
    bool? isRestDay,
  }) => CourseDay(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    dayOrder: dayOrder ?? this.dayOrder,
    name: name ?? this.name,
    isRestDay: isRestDay ?? this.isRestDay,
  );
  CourseDay copyWithCompanion(CourseDaysCompanion data) {
    return CourseDay(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      dayOrder: data.dayOrder.present ? data.dayOrder.value : this.dayOrder,
      name: data.name.present ? data.name.value : this.name,
      isRestDay: data.isRestDay.present ? data.isRestDay.value : this.isRestDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseDay(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('dayOrder: $dayOrder, ')
          ..write('name: $name, ')
          ..write('isRestDay: $isRestDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, dayOrder, name, isRestDay);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseDay &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.dayOrder == this.dayOrder &&
          other.name == this.name &&
          other.isRestDay == this.isRestDay);
}

class CourseDaysCompanion extends UpdateCompanion<CourseDay> {
  final Value<String> id;
  final Value<String> courseId;
  final Value<int> dayOrder;
  final Value<String> name;
  final Value<bool> isRestDay;
  final Value<int> rowid;
  const CourseDaysCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.dayOrder = const Value.absent(),
    this.name = const Value.absent(),
    this.isRestDay = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseDaysCompanion.insert({
    required String id,
    required String courseId,
    required int dayOrder,
    required String name,
    this.isRestDay = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       courseId = Value(courseId),
       dayOrder = Value(dayOrder),
       name = Value(name);
  static Insertable<CourseDay> custom({
    Expression<String>? id,
    Expression<String>? courseId,
    Expression<int>? dayOrder,
    Expression<String>? name,
    Expression<bool>? isRestDay,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (dayOrder != null) 'day_order': dayOrder,
      if (name != null) 'name': name,
      if (isRestDay != null) 'is_rest_day': isRestDay,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseDaysCompanion copyWith({
    Value<String>? id,
    Value<String>? courseId,
    Value<int>? dayOrder,
    Value<String>? name,
    Value<bool>? isRestDay,
    Value<int>? rowid,
  }) {
    return CourseDaysCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      dayOrder: dayOrder ?? this.dayOrder,
      name: name ?? this.name,
      isRestDay: isRestDay ?? this.isRestDay,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (dayOrder.present) {
      map['day_order'] = Variable<int>(dayOrder.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isRestDay.present) {
      map['is_rest_day'] = Variable<bool>(isRestDay.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseDaysCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('dayOrder: $dayOrder, ')
          ..write('name: $name, ')
          ..write('isRestDay: $isRestDay, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CourseExercisesTable extends CourseExercises
    with TableInfo<$CourseExercisesTable, CourseExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseDayIdMeta = const VerificationMeta(
    'courseDayId',
  );
  @override
  late final GeneratedColumn<String> courseDayId = GeneratedColumn<String>(
    'course_day_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_days (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseDataMeta = const VerificationMeta(
    'exerciseData',
  );
  @override
  late final GeneratedColumn<String> exerciseData = GeneratedColumn<String>(
    'exercise_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseOrderMeta = const VerificationMeta(
    'exerciseOrder',
  );
  @override
  late final GeneratedColumn<int> exerciseOrder = GeneratedColumn<int>(
    'exercise_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseDayId,
    exerciseId,
    exerciseData,
    exerciseOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_day_id')) {
      context.handle(
        _courseDayIdMeta,
        courseDayId.isAcceptableOrUnknown(
          data['course_day_id']!,
          _courseDayIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_courseDayIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('exercise_data')) {
      context.handle(
        _exerciseDataMeta,
        exerciseData.isAcceptableOrUnknown(
          data['exercise_data']!,
          _exerciseDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseDataMeta);
    }
    if (data.containsKey('exercise_order')) {
      context.handle(
        _exerciseOrderMeta,
        exerciseOrder.isAcceptableOrUnknown(
          data['exercise_order']!,
          _exerciseOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      courseDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_day_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      exerciseData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_data'],
      )!,
      exerciseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_order'],
      )!,
    );
  }

  @override
  $CourseExercisesTable createAlias(String alias) {
    return $CourseExercisesTable(attachedDatabase, alias);
  }
}

class CourseExercise extends DataClass implements Insertable<CourseExercise> {
  final String id;
  final String courseDayId;
  final String exerciseId;
  final String exerciseData;
  final int exerciseOrder;
  const CourseExercise({
    required this.id,
    required this.courseDayId,
    required this.exerciseId,
    required this.exerciseData,
    required this.exerciseOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_day_id'] = Variable<String>(courseDayId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['exercise_data'] = Variable<String>(exerciseData);
    map['exercise_order'] = Variable<int>(exerciseOrder);
    return map;
  }

  CourseExercisesCompanion toCompanion(bool nullToAbsent) {
    return CourseExercisesCompanion(
      id: Value(id),
      courseDayId: Value(courseDayId),
      exerciseId: Value(exerciseId),
      exerciseData: Value(exerciseData),
      exerciseOrder: Value(exerciseOrder),
    );
  }

  factory CourseExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseExercise(
      id: serializer.fromJson<String>(json['id']),
      courseDayId: serializer.fromJson<String>(json['courseDayId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      exerciseData: serializer.fromJson<String>(json['exerciseData']),
      exerciseOrder: serializer.fromJson<int>(json['exerciseOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'courseDayId': serializer.toJson<String>(courseDayId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'exerciseData': serializer.toJson<String>(exerciseData),
      'exerciseOrder': serializer.toJson<int>(exerciseOrder),
    };
  }

  CourseExercise copyWith({
    String? id,
    String? courseDayId,
    String? exerciseId,
    String? exerciseData,
    int? exerciseOrder,
  }) => CourseExercise(
    id: id ?? this.id,
    courseDayId: courseDayId ?? this.courseDayId,
    exerciseId: exerciseId ?? this.exerciseId,
    exerciseData: exerciseData ?? this.exerciseData,
    exerciseOrder: exerciseOrder ?? this.exerciseOrder,
  );
  CourseExercise copyWithCompanion(CourseExercisesCompanion data) {
    return CourseExercise(
      id: data.id.present ? data.id.value : this.id,
      courseDayId: data.courseDayId.present
          ? data.courseDayId.value
          : this.courseDayId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      exerciseData: data.exerciseData.present
          ? data.exerciseData.value
          : this.exerciseData,
      exerciseOrder: data.exerciseOrder.present
          ? data.exerciseOrder.value
          : this.exerciseOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseExercise(')
          ..write('id: $id, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseData: $exerciseData, ')
          ..write('exerciseOrder: $exerciseOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, courseDayId, exerciseId, exerciseData, exerciseOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseExercise &&
          other.id == this.id &&
          other.courseDayId == this.courseDayId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseData == this.exerciseData &&
          other.exerciseOrder == this.exerciseOrder);
}

class CourseExercisesCompanion extends UpdateCompanion<CourseExercise> {
  final Value<String> id;
  final Value<String> courseDayId;
  final Value<String> exerciseId;
  final Value<String> exerciseData;
  final Value<int> exerciseOrder;
  final Value<int> rowid;
  const CourseExercisesCompanion({
    this.id = const Value.absent(),
    this.courseDayId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseData = const Value.absent(),
    this.exerciseOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseExercisesCompanion.insert({
    required String id,
    required String courseDayId,
    required String exerciseId,
    required String exerciseData,
    required int exerciseOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       courseDayId = Value(courseDayId),
       exerciseId = Value(exerciseId),
       exerciseData = Value(exerciseData),
       exerciseOrder = Value(exerciseOrder);
  static Insertable<CourseExercise> custom({
    Expression<String>? id,
    Expression<String>? courseDayId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseData,
    Expression<int>? exerciseOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseDayId != null) 'course_day_id': courseDayId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseData != null) 'exercise_data': exerciseData,
      if (exerciseOrder != null) 'exercise_order': exerciseOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? courseDayId,
    Value<String>? exerciseId,
    Value<String>? exerciseData,
    Value<int>? exerciseOrder,
    Value<int>? rowid,
  }) {
    return CourseExercisesCompanion(
      id: id ?? this.id,
      courseDayId: courseDayId ?? this.courseDayId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseData: exerciseData ?? this.exerciseData,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseDayId.present) {
      map['course_day_id'] = Variable<String>(courseDayId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseData.present) {
      map['exercise_data'] = Variable<String>(exerciseData.value);
    }
    if (exerciseOrder.present) {
      map['exercise_order'] = Variable<int>(exerciseOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseExercisesCompanion(')
          ..write('id: $id, ')
          ..write('courseDayId: $courseDayId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseData: $exerciseData, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CourseExerciseSetsTable extends CourseExerciseSets
    with TableInfo<$CourseExerciseSetsTable, CourseExerciseSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseExerciseSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseExerciseIdMeta = const VerificationMeta(
    'courseExerciseId',
  );
  @override
  late final GeneratedColumn<String> courseExerciseId = GeneratedColumn<String>(
    'course_exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<int> setNumber = GeneratedColumn<int>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (set_number > 0)',
  );
  static const VerificationMeta _targetWeightMeta = const VerificationMeta(
    'targetWeight',
  );
  @override
  late final GeneratedColumn<double> targetWeight = GeneratedColumn<double>(
    'target_weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: Constant(0.0),
  );
  static const VerificationMeta _targetRepsMeta = const VerificationMeta(
    'targetReps',
  );
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
    'target_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (target_reps >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseExerciseId,
    setNumber,
    targetWeight,
    targetReps,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_exercise_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseExerciseSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_exercise_id')) {
      context.handle(
        _courseExerciseIdMeta,
        courseExerciseId.isAcceptableOrUnknown(
          data['course_exercise_id']!,
          _courseExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_courseExerciseIdMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    if (data.containsKey('target_weight')) {
      context.handle(
        _targetWeightMeta,
        targetWeight.isAcceptableOrUnknown(
          data['target_weight']!,
          _targetWeightMeta,
        ),
      );
    }
    if (data.containsKey('target_reps')) {
      context.handle(
        _targetRepsMeta,
        targetReps.isAcceptableOrUnknown(data['target_reps']!, _targetRepsMeta),
      );
    } else if (isInserting) {
      context.missing(_targetRepsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseExerciseSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseExerciseSet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      courseExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_exercise_id'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_number'],
      )!,
      targetWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_weight'],
      )!,
      targetReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_reps'],
      )!,
    );
  }

  @override
  $CourseExerciseSetsTable createAlias(String alias) {
    return $CourseExerciseSetsTable(attachedDatabase, alias);
  }
}

class CourseExerciseSet extends DataClass
    implements Insertable<CourseExerciseSet> {
  final String id;
  final String courseExerciseId;
  final int setNumber;
  final double targetWeight;
  final int targetReps;
  const CourseExerciseSet({
    required this.id,
    required this.courseExerciseId,
    required this.setNumber,
    required this.targetWeight,
    required this.targetReps,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_exercise_id'] = Variable<String>(courseExerciseId);
    map['set_number'] = Variable<int>(setNumber);
    map['target_weight'] = Variable<double>(targetWeight);
    map['target_reps'] = Variable<int>(targetReps);
    return map;
  }

  CourseExerciseSetsCompanion toCompanion(bool nullToAbsent) {
    return CourseExerciseSetsCompanion(
      id: Value(id),
      courseExerciseId: Value(courseExerciseId),
      setNumber: Value(setNumber),
      targetWeight: Value(targetWeight),
      targetReps: Value(targetReps),
    );
  }

  factory CourseExerciseSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseExerciseSet(
      id: serializer.fromJson<String>(json['id']),
      courseExerciseId: serializer.fromJson<String>(json['courseExerciseId']),
      setNumber: serializer.fromJson<int>(json['setNumber']),
      targetWeight: serializer.fromJson<double>(json['targetWeight']),
      targetReps: serializer.fromJson<int>(json['targetReps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'courseExerciseId': serializer.toJson<String>(courseExerciseId),
      'setNumber': serializer.toJson<int>(setNumber),
      'targetWeight': serializer.toJson<double>(targetWeight),
      'targetReps': serializer.toJson<int>(targetReps),
    };
  }

  CourseExerciseSet copyWith({
    String? id,
    String? courseExerciseId,
    int? setNumber,
    double? targetWeight,
    int? targetReps,
  }) => CourseExerciseSet(
    id: id ?? this.id,
    courseExerciseId: courseExerciseId ?? this.courseExerciseId,
    setNumber: setNumber ?? this.setNumber,
    targetWeight: targetWeight ?? this.targetWeight,
    targetReps: targetReps ?? this.targetReps,
  );
  CourseExerciseSet copyWithCompanion(CourseExerciseSetsCompanion data) {
    return CourseExerciseSet(
      id: data.id.present ? data.id.value : this.id,
      courseExerciseId: data.courseExerciseId.present
          ? data.courseExerciseId.value
          : this.courseExerciseId,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      targetWeight: data.targetWeight.present
          ? data.targetWeight.value
          : this.targetWeight,
      targetReps: data.targetReps.present
          ? data.targetReps.value
          : this.targetReps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseExerciseSet(')
          ..write('id: $id, ')
          ..write('courseExerciseId: $courseExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('targetWeight: $targetWeight, ')
          ..write('targetReps: $targetReps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, courseExerciseId, setNumber, targetWeight, targetReps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseExerciseSet &&
          other.id == this.id &&
          other.courseExerciseId == this.courseExerciseId &&
          other.setNumber == this.setNumber &&
          other.targetWeight == this.targetWeight &&
          other.targetReps == this.targetReps);
}

class CourseExerciseSetsCompanion extends UpdateCompanion<CourseExerciseSet> {
  final Value<String> id;
  final Value<String> courseExerciseId;
  final Value<int> setNumber;
  final Value<double> targetWeight;
  final Value<int> targetReps;
  final Value<int> rowid;
  const CourseExerciseSetsCompanion({
    this.id = const Value.absent(),
    this.courseExerciseId = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.targetWeight = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseExerciseSetsCompanion.insert({
    required String id,
    required String courseExerciseId,
    required int setNumber,
    this.targetWeight = const Value.absent(),
    required int targetReps,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       courseExerciseId = Value(courseExerciseId),
       setNumber = Value(setNumber),
       targetReps = Value(targetReps);
  static Insertable<CourseExerciseSet> custom({
    Expression<String>? id,
    Expression<String>? courseExerciseId,
    Expression<int>? setNumber,
    Expression<double>? targetWeight,
    Expression<int>? targetReps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseExerciseId != null) 'course_exercise_id': courseExerciseId,
      if (setNumber != null) 'set_number': setNumber,
      if (targetWeight != null) 'target_weight': targetWeight,
      if (targetReps != null) 'target_reps': targetReps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseExerciseSetsCompanion copyWith({
    Value<String>? id,
    Value<String>? courseExerciseId,
    Value<int>? setNumber,
    Value<double>? targetWeight,
    Value<int>? targetReps,
    Value<int>? rowid,
  }) {
    return CourseExerciseSetsCompanion(
      id: id ?? this.id,
      courseExerciseId: courseExerciseId ?? this.courseExerciseId,
      setNumber: setNumber ?? this.setNumber,
      targetWeight: targetWeight ?? this.targetWeight,
      targetReps: targetReps ?? this.targetReps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseExerciseId.present) {
      map['course_exercise_id'] = Variable<String>(courseExerciseId.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<int>(setNumber.value);
    }
    if (targetWeight.present) {
      map['target_weight'] = Variable<double>(targetWeight.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseExerciseSetsCompanion(')
          ..write('id: $id, ')
          ..write('courseExerciseId: $courseExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('targetWeight: $targetWeight, ')
          ..write('targetReps: $targetReps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkoutSessionsTable workoutSessions = $WorkoutSessionsTable(
    this,
  );
  late final $WorkoutExercisesTable workoutExercises = $WorkoutExercisesTable(
    this,
  );
  late final $WorkoutSetsTable workoutSets = $WorkoutSetsTable(this);
  late final $TrainingProgramsTable trainingPrograms = $TrainingProgramsTable(
    this,
  );
  late final $ProgramExercisesTable programExercises = $ProgramExercisesTable(
    this,
  );
  late final $ProgramSetsTable programSets = $ProgramSetsTable(this);
  late final $TrainingCycleTable trainingCycle = $TrainingCycleTable(this);
  late final $ActiveWorkoutSessionsTable activeWorkoutSessions =
      $ActiveWorkoutSessionsTable(this);
  late final $ActiveWorkoutExercisesTable activeWorkoutExercises =
      $ActiveWorkoutExercisesTable(this);
  late final $ActiveWorkoutSetsTable activeWorkoutSets =
      $ActiveWorkoutSetsTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $TrainingCoursesTable trainingCourses = $TrainingCoursesTable(
    this,
  );
  late final $CourseDaysTable courseDays = $CourseDaysTable(this);
  late final $CourseExercisesTable courseExercises = $CourseExercisesTable(
    this,
  );
  late final $CourseExerciseSetsTable courseExerciseSets =
      $CourseExerciseSetsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    workoutSessions,
    workoutExercises,
    workoutSets,
    trainingPrograms,
    programExercises,
    programSets,
    trainingCycle,
    activeWorkoutSessions,
    activeWorkoutExercises,
    activeWorkoutSets,
    userProfiles,
    trainingCourses,
    courseDays,
    courseExercises,
    courseExerciseSets,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_sets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'program_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_sets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'active_workout_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('active_workout_exercises', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'active_workout_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('active_workout_sets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_courses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_days',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_exercise_sets', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$WorkoutSessionsTableCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      required String id,
      required String type,
      Value<String?> programName,
      Value<String?> courseId,
      Value<String?> courseDayId,
      required DateTime startTime,
      required DateTime endTime,
      Value<int> rowid,
    });
typedef $$WorkoutSessionsTableUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String?> programName,
      Value<String?> courseId,
      Value<String?> courseDayId,
      Value<DateTime> startTime,
      Value<DateTime> endTime,
      Value<int> rowid,
    });

final class $$WorkoutSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $WorkoutSessionsTable, WorkoutSession> {
  $$WorkoutSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExercise>>
  _workoutExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutExercises,
    aliasName: 'workout_sessions__id__workout_exercises__session_id',
  );

  $$WorkoutExercisesTableProcessedTableManager get workoutExercisesRefs {
    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get courseId => $composableBuilder(
    column: $table.courseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> workoutExercisesRefs(
    Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f,
  ) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get courseId => $composableBuilder(
    column: $table.courseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  Expression<T> workoutExercisesRefs<T extends Object>(
    Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f,
  ) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSession,
          $$WorkoutSessionsTableFilterComposer,
          $$WorkoutSessionsTableOrderingComposer,
          $$WorkoutSessionsTableAnnotationComposer,
          $$WorkoutSessionsTableCreateCompanionBuilder,
          $$WorkoutSessionsTableUpdateCompanionBuilder,
          (WorkoutSession, $$WorkoutSessionsTableReferences),
          WorkoutSession,
          PrefetchHooks Function({bool workoutExercisesRefs})
        > {
  $$WorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $WorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> programName = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> courseDayId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime> endTime = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                id: id,
                type: type,
                programName: programName,
                courseId: courseId,
                courseDayId: courseDayId,
                startTime: startTime,
                endTime: endTime,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                Value<String?> programName = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> courseDayId = const Value.absent(),
                required DateTime startTime,
                required DateTime endTime,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion.insert(
                id: id,
                type: type,
                programName: programName,
                courseId: courseId,
                courseDayId: courseDayId,
                startTime: startTime,
                endTime: endTime,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutSessionsTable, WorkoutSession>(table),
                  $$WorkoutSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutExercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workoutExercisesRefs) db.workoutExercises,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutExercisesRefs)
                    await $_getPrefetchedDataByColumns<
                      WorkoutSession,
                      $WorkoutSessionsTable,
                      WorkoutExercise,
                      $WorkoutExercisesTable
                    >(
                      currentTable: table,
                      referencedTable: $$WorkoutSessionsTableReferences
                          ._workoutExercisesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$WorkoutSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).workoutExercisesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSessionsTable,
      WorkoutSession,
      $$WorkoutSessionsTableFilterComposer,
      $$WorkoutSessionsTableOrderingComposer,
      $$WorkoutSessionsTableAnnotationComposer,
      $$WorkoutSessionsTableCreateCompanionBuilder,
      $$WorkoutSessionsTableUpdateCompanionBuilder,
      (WorkoutSession, $$WorkoutSessionsTableReferences),
      WorkoutSession,
      PrefetchHooks Function({bool workoutExercisesRefs})
    >;
typedef $$WorkoutExercisesTableCreateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      required String id,
      required String sessionId,
      required String exerciseId,
      required String exerciseName,
      Value<String?> exerciseNameEn,
      required String muscleGroup,
      Value<String?> muscleGroupEn,
      required int exerciseOrder,
      Value<int> rowid,
    });
typedef $$WorkoutExercisesTableUpdateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<String> exerciseName,
      Value<String?> exerciseNameEn,
      Value<String> muscleGroup,
      Value<String?> muscleGroupEn,
      Value<int> exerciseOrder,
      Value<int> rowid,
    });

final class $$WorkoutExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $WorkoutExercisesTable, WorkoutExercise> {
  $$WorkoutExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkoutSessionsTable _sessionIdTable(_$AppDatabase db) => db
      .workoutSessions
      .createAlias('workout_exercises__session_id__workout_sessions__id');

  $$WorkoutSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$WorkoutSessionsTableTableManager(
      $_db,
      $_db.workoutSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutSetsTable, List<WorkoutSet>>
  _workoutSetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutSets,
    aliasName: 'workout_exercises__id__workout_sets__workout_exercise_id',
  );

  $$WorkoutSetsTableProcessedTableManager get workoutSetsRefs {
    final manager = $$WorkoutSetsTableTableManager($_db, $_db.workoutSets)
        .filter(
          (f) => f.workoutExerciseId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseName => $composableBuilder(
    column: $table.exerciseName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseNameEn => $composableBuilder(
    column: $table.exerciseNameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get muscleGroupEn => $composableBuilder(
    column: $table.muscleGroupEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutSessionsTableFilterComposer get sessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutSetsRefs(
    Expression<bool> Function($$WorkoutSetsTableFilterComposer f) f,
  ) {
    final $$WorkoutSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.workoutExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseName => $composableBuilder(
    column: $table.exerciseName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseNameEn => $composableBuilder(
    column: $table.exerciseNameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muscleGroupEn => $composableBuilder(
    column: $table.muscleGroupEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutSessionsTableOrderingComposer get sessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exerciseName => $composableBuilder(
    column: $table.exerciseName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exerciseNameEn => $composableBuilder(
    column: $table.exerciseNameEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get muscleGroupEn => $composableBuilder(
    column: $table.muscleGroupEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => column,
  );

  $$WorkoutSessionsTableAnnotationComposer get sessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutSetsRefs<T extends Object>(
    Expression<T> Function($$WorkoutSetsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutSetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.workoutExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutExercisesTable,
          WorkoutExercise,
          $$WorkoutExercisesTableFilterComposer,
          $$WorkoutExercisesTableOrderingComposer,
          $$WorkoutExercisesTableAnnotationComposer,
          $$WorkoutExercisesTableCreateCompanionBuilder,
          $$WorkoutExercisesTableUpdateCompanionBuilder,
          (WorkoutExercise, $$WorkoutExercisesTableReferences),
          WorkoutExercise,
          PrefetchHooks Function({bool sessionId, bool workoutSetsRefs})
        > {
  $$WorkoutExercisesTableTableManager(
    _$AppDatabase db,
    $WorkoutExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String> exerciseName = const Value.absent(),
                Value<String?> exerciseNameEn = const Value.absent(),
                Value<String> muscleGroup = const Value.absent(),
                Value<String?> muscleGroupEn = const Value.absent(),
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExercisesCompanion(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                exerciseName: exerciseName,
                exerciseNameEn: exerciseNameEn,
                muscleGroup: muscleGroup,
                muscleGroupEn: muscleGroupEn,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String exerciseId,
                required String exerciseName,
                Value<String?> exerciseNameEn = const Value.absent(),
                required String muscleGroup,
                Value<String?> muscleGroupEn = const Value.absent(),
                required int exerciseOrder,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExercisesCompanion.insert(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                exerciseName: exerciseName,
                exerciseNameEn: exerciseNameEn,
                muscleGroup: muscleGroup,
                muscleGroupEn: muscleGroupEn,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutExercisesTable, WorkoutExercise>(table),
                  $$WorkoutExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sessionId = false, workoutSetsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutSetsRefs) db.workoutSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable: $$WorkoutExercisesTableReferences
                                ._sessionIdTable(db),
                            referencedColumn: $$WorkoutExercisesTableReferences
                                ._sessionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutSetsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutExercise,
                          $WorkoutExercisesTable,
                          WorkoutSet,
                          $WorkoutSetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkoutExercisesTableReferences
                              ._workoutSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkoutExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'workout_exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkoutExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutExercisesTable,
      WorkoutExercise,
      $$WorkoutExercisesTableFilterComposer,
      $$WorkoutExercisesTableOrderingComposer,
      $$WorkoutExercisesTableAnnotationComposer,
      $$WorkoutExercisesTableCreateCompanionBuilder,
      $$WorkoutExercisesTableUpdateCompanionBuilder,
      (WorkoutExercise, $$WorkoutExercisesTableReferences),
      WorkoutExercise,
      PrefetchHooks Function({bool sessionId, bool workoutSetsRefs})
    >;
typedef $$WorkoutSetsTableCreateCompanionBuilder =
    WorkoutSetsCompanion Function({
      required String id,
      required String workoutExerciseId,
      required int setNumber,
      required double weight,
      required int reps,
      required bool isCompleted,
      Value<int> rowid,
    });
typedef $$WorkoutSetsTableUpdateCompanionBuilder =
    WorkoutSetsCompanion Function({
      Value<String> id,
      Value<String> workoutExerciseId,
      Value<int> setNumber,
      Value<double> weight,
      Value<int> reps,
      Value<bool> isCompleted,
      Value<int> rowid,
    });

final class $$WorkoutSetsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutSetsTable, WorkoutSet> {
  $$WorkoutSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutExercisesTable _workoutExerciseIdTable(_$AppDatabase db) => db
      .workoutExercises
      .createAlias('workout_sets__workout_exercise_id__workout_exercises__id');

  $$WorkoutExercisesTableProcessedTableManager get workoutExerciseId {
    final $_column = $_itemColumn<String>('workout_exercise_id')!;

    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorkoutSetsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutExercisesTableFilterComposer get workoutExerciseId {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutExercisesTableOrderingComposer get workoutExerciseId {
    final $$WorkoutExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  $$WorkoutExercisesTableAnnotationComposer get workoutExerciseId {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSetsTable,
          WorkoutSet,
          $$WorkoutSetsTableFilterComposer,
          $$WorkoutSetsTableOrderingComposer,
          $$WorkoutSetsTableAnnotationComposer,
          $$WorkoutSetsTableCreateCompanionBuilder,
          $$WorkoutSetsTableUpdateCompanionBuilder,
          (WorkoutSet, $$WorkoutSetsTableReferences),
          WorkoutSet,
          PrefetchHooks Function({bool workoutExerciseId})
        > {
  $$WorkoutSetsTableTableManager(_$AppDatabase db, $WorkoutSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workoutExerciseId = const Value.absent(),
                Value<int> setNumber = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetsCompanion(
                id: id,
                workoutExerciseId: workoutExerciseId,
                setNumber: setNumber,
                weight: weight,
                reps: reps,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workoutExerciseId,
                required int setNumber,
                required double weight,
                required int reps,
                required bool isCompleted,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetsCompanion.insert(
                id: id,
                workoutExerciseId: workoutExerciseId,
                setNumber: setNumber,
                weight: weight,
                reps: reps,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutSetsTable, WorkoutSet>(table),
                  $$WorkoutSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workoutExerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workoutExerciseId,
                        referencedTable: $$WorkoutSetsTableReferences
                            ._workoutExerciseIdTable(db),
                        referencedColumn: $$WorkoutSetsTableReferences
                            ._workoutExerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSetsTable,
      WorkoutSet,
      $$WorkoutSetsTableFilterComposer,
      $$WorkoutSetsTableOrderingComposer,
      $$WorkoutSetsTableAnnotationComposer,
      $$WorkoutSetsTableCreateCompanionBuilder,
      $$WorkoutSetsTableUpdateCompanionBuilder,
      (WorkoutSet, $$WorkoutSetsTableReferences),
      WorkoutSet,
      PrefetchHooks Function({bool workoutExerciseId})
    >;
typedef $$TrainingProgramsTableCreateCompanionBuilder =
    TrainingProgramsCompanion Function({
      required String id,
      required String nameAr,
      required String nameEn,
      required String descriptionAr,
      required String descriptionEn,
      required String levelAr,
      required String levelEn,
      required int durationWeeks,
      required int category,
      required String type,
      Value<String?> sourceProgramId,
      Value<int> rowid,
    });
typedef $$TrainingProgramsTableUpdateCompanionBuilder =
    TrainingProgramsCompanion Function({
      Value<String> id,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> descriptionAr,
      Value<String> descriptionEn,
      Value<String> levelAr,
      Value<String> levelEn,
      Value<int> durationWeeks,
      Value<int> category,
      Value<String> type,
      Value<String?> sourceProgramId,
      Value<int> rowid,
    });

final class $$TrainingProgramsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TrainingProgramsTable, TrainingProgram> {
  $$TrainingProgramsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProgramExercisesTable, List<ProgramExercise>>
  _programExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programExercises,
    aliasName: 'training_programs__id__program_exercises__program_id',
  );

  $$ProgramExercisesTableProcessedTableManager get programExercisesRefs {
    final manager = $$ProgramExercisesTableTableManager(
      $_db,
      $_db.programExercises,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _programExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingProgramsTable> {
  $$TrainingProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get levelAr => $composableBuilder(
    column: $table.levelAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get levelEn => $composableBuilder(
    column: $table.levelEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationWeeks => $composableBuilder(
    column: $table.durationWeeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceProgramId => $composableBuilder(
    column: $table.sourceProgramId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> programExercisesRefs(
    Expression<bool> Function($$ProgramExercisesTableFilterComposer f) f,
  ) {
    final $$ProgramExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programExercises,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramExercisesTableFilterComposer(
            $db: $db,
            $table: $db.programExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingProgramsTable> {
  $$TrainingProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get levelAr => $composableBuilder(
    column: $table.levelAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get levelEn => $composableBuilder(
    column: $table.levelEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationWeeks => $composableBuilder(
    column: $table.durationWeeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceProgramId => $composableBuilder(
    column: $table.sourceProgramId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingProgramsTable> {
  $$TrainingProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get levelAr =>
      $composableBuilder(column: $table.levelAr, builder: (column) => column);

  GeneratedColumn<String> get levelEn =>
      $composableBuilder(column: $table.levelEn, builder: (column) => column);

  GeneratedColumn<int> get durationWeeks => $composableBuilder(
    column: $table.durationWeeks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get sourceProgramId => $composableBuilder(
    column: $table.sourceProgramId,
    builder: (column) => column,
  );

  Expression<T> programExercisesRefs<T extends Object>(
    Expression<T> Function($$ProgramExercisesTableAnnotationComposer a) f,
  ) {
    final $$ProgramExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programExercises,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.programExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingProgramsTable,
          TrainingProgram,
          $$TrainingProgramsTableFilterComposer,
          $$TrainingProgramsTableOrderingComposer,
          $$TrainingProgramsTableAnnotationComposer,
          $$TrainingProgramsTableCreateCompanionBuilder,
          $$TrainingProgramsTableUpdateCompanionBuilder,
          (TrainingProgram, $$TrainingProgramsTableReferences),
          TrainingProgram,
          PrefetchHooks Function({bool programExercisesRefs})
        > {
  $$TrainingProgramsTableTableManager(
    _$AppDatabase db,
    $TrainingProgramsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> descriptionAr = const Value.absent(),
                Value<String> descriptionEn = const Value.absent(),
                Value<String> levelAr = const Value.absent(),
                Value<String> levelEn = const Value.absent(),
                Value<int> durationWeeks = const Value.absent(),
                Value<int> category = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> sourceProgramId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingProgramsCompanion(
                id: id,
                nameAr: nameAr,
                nameEn: nameEn,
                descriptionAr: descriptionAr,
                descriptionEn: descriptionEn,
                levelAr: levelAr,
                levelEn: levelEn,
                durationWeeks: durationWeeks,
                category: category,
                type: type,
                sourceProgramId: sourceProgramId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameAr,
                required String nameEn,
                required String descriptionAr,
                required String descriptionEn,
                required String levelAr,
                required String levelEn,
                required int durationWeeks,
                required int category,
                required String type,
                Value<String?> sourceProgramId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingProgramsCompanion.insert(
                id: id,
                nameAr: nameAr,
                nameEn: nameEn,
                descriptionAr: descriptionAr,
                descriptionEn: descriptionEn,
                levelAr: levelAr,
                levelEn: levelEn,
                durationWeeks: durationWeeks,
                category: category,
                type: type,
                sourceProgramId: sourceProgramId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingProgramsTable, TrainingProgram>(table),
                  $$TrainingProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programExercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (programExercisesRefs) db.programExercises,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (programExercisesRefs)
                    await $_getPrefetchedDataByColumns<
                      TrainingProgram,
                      $TrainingProgramsTable,
                      ProgramExercise,
                      $ProgramExercisesTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingProgramsTableReferences
                          ._programExercisesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingProgramsTableReferences(
                            db,
                            table,
                            p0,
                          ).programExercisesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'program_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingProgramsTable,
      TrainingProgram,
      $$TrainingProgramsTableFilterComposer,
      $$TrainingProgramsTableOrderingComposer,
      $$TrainingProgramsTableAnnotationComposer,
      $$TrainingProgramsTableCreateCompanionBuilder,
      $$TrainingProgramsTableUpdateCompanionBuilder,
      (TrainingProgram, $$TrainingProgramsTableReferences),
      TrainingProgram,
      PrefetchHooks Function({bool programExercisesRefs})
    >;
typedef $$ProgramExercisesTableCreateCompanionBuilder =
    ProgramExercisesCompanion Function({
      required String id,
      required String programId,
      required String exerciseId,
      required int exerciseOrder,
      Value<int> rowid,
    });
typedef $$ProgramExercisesTableUpdateCompanionBuilder =
    ProgramExercisesCompanion Function({
      Value<String> id,
      Value<String> programId,
      Value<String> exerciseId,
      Value<int> exerciseOrder,
      Value<int> rowid,
    });

final class $$ProgramExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProgramExercisesTable, ProgramExercise> {
  $$ProgramExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrainingProgramsTable _programIdTable(_$AppDatabase db) => db
      .trainingPrograms
      .createAlias('program_exercises__program_id__training_programs__id');

  $$TrainingProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<String>('program_id')!;

    final manager = $$TrainingProgramsTableTableManager(
      $_db,
      $_db.trainingPrograms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProgramSetsTable, List<ProgramSet>>
  _programSetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programSets,
    aliasName: 'program_exercises__id__program_sets__program_exercise_id',
  );

  $$ProgramSetsTableProcessedTableManager get programSetsRefs {
    final manager = $$ProgramSetsTableTableManager($_db, $_db.programSets)
        .filter(
          (f) => f.programExerciseId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_programSetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramExercisesTable> {
  $$ProgramExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingProgramsTableFilterComposer get programId {
    final $$TrainingProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.trainingPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingProgramsTableFilterComposer(
            $db: $db,
            $table: $db.trainingPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> programSetsRefs(
    Expression<bool> Function($$ProgramSetsTableFilterComposer f) f,
  ) {
    final $$ProgramSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programSets,
      getReferencedColumn: (t) => t.programExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramSetsTableFilterComposer(
            $db: $db,
            $table: $db.programSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramExercisesTable> {
  $$ProgramExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingProgramsTableOrderingComposer get programId {
    final $$TrainingProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.trainingPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.trainingPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramExercisesTable> {
  $$ProgramExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => column,
  );

  $$TrainingProgramsTableAnnotationComposer get programId {
    final $$TrainingProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.trainingPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> programSetsRefs<T extends Object>(
    Expression<T> Function($$ProgramSetsTableAnnotationComposer a) f,
  ) {
    final $$ProgramSetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programSets,
      getReferencedColumn: (t) => t.programExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramSetsTableAnnotationComposer(
            $db: $db,
            $table: $db.programSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramExercisesTable,
          ProgramExercise,
          $$ProgramExercisesTableFilterComposer,
          $$ProgramExercisesTableOrderingComposer,
          $$ProgramExercisesTableAnnotationComposer,
          $$ProgramExercisesTableCreateCompanionBuilder,
          $$ProgramExercisesTableUpdateCompanionBuilder,
          (ProgramExercise, $$ProgramExercisesTableReferences),
          ProgramExercise,
          PrefetchHooks Function({bool programId, bool programSetsRefs})
        > {
  $$ProgramExercisesTableTableManager(
    _$AppDatabase db,
    $ProgramExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> programId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgramExercisesCompanion(
                id: id,
                programId: programId,
                exerciseId: exerciseId,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String programId,
                required String exerciseId,
                required int exerciseOrder,
                Value<int> rowid = const Value.absent(),
              }) => ProgramExercisesCompanion.insert(
                id: id,
                programId: programId,
                exerciseId: exerciseId,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgramExercisesTable, ProgramExercise>(table),
                  $$ProgramExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({programId = false, programSetsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (programSetsRefs) db.programSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$ProgramExercisesTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$ProgramExercisesTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (programSetsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProgramExercise,
                          $ProgramExercisesTable,
                          ProgramSet,
                          $ProgramSetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramExercisesTableReferences
                              ._programSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).programSetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProgramExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramExercisesTable,
      ProgramExercise,
      $$ProgramExercisesTableFilterComposer,
      $$ProgramExercisesTableOrderingComposer,
      $$ProgramExercisesTableAnnotationComposer,
      $$ProgramExercisesTableCreateCompanionBuilder,
      $$ProgramExercisesTableUpdateCompanionBuilder,
      (ProgramExercise, $$ProgramExercisesTableReferences),
      ProgramExercise,
      PrefetchHooks Function({bool programId, bool programSetsRefs})
    >;
typedef $$ProgramSetsTableCreateCompanionBuilder =
    ProgramSetsCompanion Function({
      required String id,
      required String programExerciseId,
      required int setNumber,
      required double targetWeight,
      required int targetReps,
      Value<int> rowid,
    });
typedef $$ProgramSetsTableUpdateCompanionBuilder =
    ProgramSetsCompanion Function({
      Value<String> id,
      Value<String> programExerciseId,
      Value<int> setNumber,
      Value<double> targetWeight,
      Value<int> targetReps,
      Value<int> rowid,
    });

final class $$ProgramSetsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramSetsTable, ProgramSet> {
  $$ProgramSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramExercisesTable _programExerciseIdTable(_$AppDatabase db) => db
      .programExercises
      .createAlias('program_sets__program_exercise_id__program_exercises__id');

  $$ProgramExercisesTableProcessedTableManager get programExerciseId {
    final $_column = $_itemColumn<String>('program_exercise_id')!;

    final manager = $$ProgramExercisesTableTableManager(
      $_db,
      $_db.programExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgramSetsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramSetsTable> {
  $$ProgramSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramExercisesTableFilterComposer get programExerciseId {
    final $$ProgramExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programExerciseId,
      referencedTable: $db.programExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramExercisesTableFilterComposer(
            $db: $db,
            $table: $db.programExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramSetsTable> {
  $$ProgramSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramExercisesTableOrderingComposer get programExerciseId {
    final $$ProgramExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programExerciseId,
      referencedTable: $db.programExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.programExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramSetsTable> {
  $$ProgramSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => column,
  );

  $$ProgramExercisesTableAnnotationComposer get programExerciseId {
    final $$ProgramExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programExerciseId,
      referencedTable: $db.programExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.programExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramSetsTable,
          ProgramSet,
          $$ProgramSetsTableFilterComposer,
          $$ProgramSetsTableOrderingComposer,
          $$ProgramSetsTableAnnotationComposer,
          $$ProgramSetsTableCreateCompanionBuilder,
          $$ProgramSetsTableUpdateCompanionBuilder,
          (ProgramSet, $$ProgramSetsTableReferences),
          ProgramSet,
          PrefetchHooks Function({bool programExerciseId})
        > {
  $$ProgramSetsTableTableManager(_$AppDatabase db, $ProgramSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> programExerciseId = const Value.absent(),
                Value<int> setNumber = const Value.absent(),
                Value<double> targetWeight = const Value.absent(),
                Value<int> targetReps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgramSetsCompanion(
                id: id,
                programExerciseId: programExerciseId,
                setNumber: setNumber,
                targetWeight: targetWeight,
                targetReps: targetReps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String programExerciseId,
                required int setNumber,
                required double targetWeight,
                required int targetReps,
                Value<int> rowid = const Value.absent(),
              }) => ProgramSetsCompanion.insert(
                id: id,
                programExerciseId: programExerciseId,
                setNumber: setNumber,
                targetWeight: targetWeight,
                targetReps: targetReps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgramSetsTable, ProgramSet>(table),
                  $$ProgramSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (programExerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programExerciseId,
                        referencedTable: $$ProgramSetsTableReferences
                            ._programExerciseIdTable(db),
                        referencedColumn: $$ProgramSetsTableReferences
                            ._programExerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProgramSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramSetsTable,
      ProgramSet,
      $$ProgramSetsTableFilterComposer,
      $$ProgramSetsTableOrderingComposer,
      $$ProgramSetsTableAnnotationComposer,
      $$ProgramSetsTableCreateCompanionBuilder,
      $$ProgramSetsTableUpdateCompanionBuilder,
      (ProgramSet, $$ProgramSetsTableReferences),
      ProgramSet,
      PrefetchHooks Function({bool programExerciseId})
    >;
typedef $$TrainingCycleTableCreateCompanionBuilder =
    TrainingCycleCompanion Function({
      Value<int> id,
      required DateTime startDate,
      Value<int> targetDays,
    });
typedef $$TrainingCycleTableUpdateCompanionBuilder =
    TrainingCycleCompanion Function({
      Value<int> id,
      Value<DateTime> startDate,
      Value<int> targetDays,
    });

class $$TrainingCycleTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingCycleTable> {
  $$TrainingCycleTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrainingCycleTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingCycleTable> {
  $$TrainingCycleTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingCycleTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingCycleTable> {
  $$TrainingCycleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => column,
  );
}

class $$TrainingCycleTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingCycleTable,
          TrainingCycleData,
          $$TrainingCycleTableFilterComposer,
          $$TrainingCycleTableOrderingComposer,
          $$TrainingCycleTableAnnotationComposer,
          $$TrainingCycleTableCreateCompanionBuilder,
          $$TrainingCycleTableUpdateCompanionBuilder,
          (
            TrainingCycleData,
            BaseReferences<
              _$AppDatabase,
              $TrainingCycleTable,
              TrainingCycleData
            >,
          ),
          TrainingCycleData,
          PrefetchHooks Function()
        > {
  $$TrainingCycleTableTableManager(_$AppDatabase db, $TrainingCycleTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingCycleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingCycleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingCycleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<int> targetDays = const Value.absent(),
              }) => TrainingCycleCompanion(
                id: id,
                startDate: startDate,
                targetDays: targetDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startDate,
                Value<int> targetDays = const Value.absent(),
              }) => TrainingCycleCompanion.insert(
                id: id,
                startDate: startDate,
                targetDays: targetDays,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingCycleTable, TrainingCycleData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TrainingCycleTable,
                    TrainingCycleData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrainingCycleTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingCycleTable,
      TrainingCycleData,
      $$TrainingCycleTableFilterComposer,
      $$TrainingCycleTableOrderingComposer,
      $$TrainingCycleTableAnnotationComposer,
      $$TrainingCycleTableCreateCompanionBuilder,
      $$TrainingCycleTableUpdateCompanionBuilder,
      (
        TrainingCycleData,
        BaseReferences<_$AppDatabase, $TrainingCycleTable, TrainingCycleData>,
      ),
      TrainingCycleData,
      PrefetchHooks Function()
    >;
typedef $$ActiveWorkoutSessionsTableCreateCompanionBuilder =
    ActiveWorkoutSessionsCompanion Function({
      required String id,
      required String type,
      Value<String?> programName,
      Value<String?> courseId,
      Value<String?> courseDayId,
      required DateTime startTime,
      Value<int> rowid,
    });
typedef $$ActiveWorkoutSessionsTableUpdateCompanionBuilder =
    ActiveWorkoutSessionsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String?> programName,
      Value<String?> courseId,
      Value<String?> courseDayId,
      Value<DateTime> startTime,
      Value<int> rowid,
    });

final class $$ActiveWorkoutSessionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ActiveWorkoutSessionsTable,
          ActiveWorkoutSession
        > {
  $$ActiveWorkoutSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ActiveWorkoutExercisesTable,
    List<ActiveWorkoutExercise>
  >
  _activeWorkoutExercisesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.activeWorkoutExercises,
        aliasName:
            'active_workout_sessions__id__active_workout_exercises__session_id',
      );

  $$ActiveWorkoutExercisesTableProcessedTableManager
  get activeWorkoutExercisesRefs {
    final manager = $$ActiveWorkoutExercisesTableTableManager(
      $_db,
      $_db.activeWorkoutExercises,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _activeWorkoutExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActiveWorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSessionsTable> {
  $$ActiveWorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get courseId => $composableBuilder(
    column: $table.courseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> activeWorkoutExercisesRefs(
    Expression<bool> Function($$ActiveWorkoutExercisesTableFilterComposer f) f,
  ) {
    final $$ActiveWorkoutExercisesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.activeWorkoutExercises,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutExercisesTableFilterComposer(
                $db: $db,
                $table: $db.activeWorkoutExercises,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ActiveWorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSessionsTable> {
  $$ActiveWorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get courseId => $composableBuilder(
    column: $table.courseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActiveWorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSessionsTable> {
  $$ActiveWorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get programName => $composableBuilder(
    column: $table.programName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get courseDayId => $composableBuilder(
    column: $table.courseDayId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  Expression<T> activeWorkoutExercisesRefs<T extends Object>(
    Expression<T> Function($$ActiveWorkoutExercisesTableAnnotationComposer a) f,
  ) {
    final $$ActiveWorkoutExercisesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.activeWorkoutExercises,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutExercisesTableAnnotationComposer(
                $db: $db,
                $table: $db.activeWorkoutExercises,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ActiveWorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveWorkoutSessionsTable,
          ActiveWorkoutSession,
          $$ActiveWorkoutSessionsTableFilterComposer,
          $$ActiveWorkoutSessionsTableOrderingComposer,
          $$ActiveWorkoutSessionsTableAnnotationComposer,
          $$ActiveWorkoutSessionsTableCreateCompanionBuilder,
          $$ActiveWorkoutSessionsTableUpdateCompanionBuilder,
          (ActiveWorkoutSession, $$ActiveWorkoutSessionsTableReferences),
          ActiveWorkoutSession,
          PrefetchHooks Function({bool activeWorkoutExercisesRefs})
        > {
  $$ActiveWorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $ActiveWorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveWorkoutSessionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ActiveWorkoutSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ActiveWorkoutSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> programName = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> courseDayId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutSessionsCompanion(
                id: id,
                type: type,
                programName: programName,
                courseId: courseId,
                courseDayId: courseDayId,
                startTime: startTime,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                Value<String?> programName = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> courseDayId = const Value.absent(),
                required DateTime startTime,
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutSessionsCompanion.insert(
                id: id,
                type: type,
                programName: programName,
                courseId: courseId,
                courseDayId: courseDayId,
                startTime: startTime,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ActiveWorkoutSessionsTable,
                    ActiveWorkoutSession
                  >(table),
                  $$ActiveWorkoutSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activeWorkoutExercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (activeWorkoutExercisesRefs) db.activeWorkoutExercises,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (activeWorkoutExercisesRefs)
                    await $_getPrefetchedDataByColumns<
                      ActiveWorkoutSession,
                      $ActiveWorkoutSessionsTable,
                      ActiveWorkoutExercise,
                      $ActiveWorkoutExercisesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ActiveWorkoutSessionsTableReferences
                          ._activeWorkoutExercisesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ActiveWorkoutSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).activeWorkoutExercisesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ActiveWorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveWorkoutSessionsTable,
      ActiveWorkoutSession,
      $$ActiveWorkoutSessionsTableFilterComposer,
      $$ActiveWorkoutSessionsTableOrderingComposer,
      $$ActiveWorkoutSessionsTableAnnotationComposer,
      $$ActiveWorkoutSessionsTableCreateCompanionBuilder,
      $$ActiveWorkoutSessionsTableUpdateCompanionBuilder,
      (ActiveWorkoutSession, $$ActiveWorkoutSessionsTableReferences),
      ActiveWorkoutSession,
      PrefetchHooks Function({bool activeWorkoutExercisesRefs})
    >;
typedef $$ActiveWorkoutExercisesTableCreateCompanionBuilder =
    ActiveWorkoutExercisesCompanion Function({
      required String id,
      required String sessionId,
      required String exerciseData,
      required int exerciseOrder,
      Value<int> rowid,
    });
typedef $$ActiveWorkoutExercisesTableUpdateCompanionBuilder =
    ActiveWorkoutExercisesCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> exerciseData,
      Value<int> exerciseOrder,
      Value<int> rowid,
    });

final class $$ActiveWorkoutExercisesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ActiveWorkoutExercisesTable,
          ActiveWorkoutExercise
        > {
  $$ActiveWorkoutExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ActiveWorkoutSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.activeWorkoutSessions.createAlias(
        'active_workout_exercises__session_id__active_workout_sessions__id',
      );

  $$ActiveWorkoutSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$ActiveWorkoutSessionsTableTableManager(
      $_db,
      $_db.activeWorkoutSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ActiveWorkoutSetsTable, List<ActiveWorkoutSet>>
  _activeWorkoutSetsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.activeWorkoutSets,
        aliasName: 'active_workout_exercises__id__active_workout_sets__workout_exercise_id',
      );

  $$ActiveWorkoutSetsTableProcessedTableManager get activeWorkoutSetsRefs {
    final manager =
        $$ActiveWorkoutSetsTableTableManager(
          $_db,
          $_db.activeWorkoutSets,
        ).filter(
          (f) => f.workoutExerciseId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _activeWorkoutSetsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActiveWorkoutExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutExercisesTable> {
  $$ActiveWorkoutExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ActiveWorkoutSessionsTableFilterComposer get sessionId {
    final $$ActiveWorkoutSessionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.activeWorkoutSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutSessionsTableFilterComposer(
                $db: $db,
                $table: $db.activeWorkoutSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> activeWorkoutSetsRefs(
    Expression<bool> Function($$ActiveWorkoutSetsTableFilterComposer f) f,
  ) {
    final $$ActiveWorkoutSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeWorkoutSets,
      getReferencedColumn: (t) => t.workoutExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveWorkoutSetsTableFilterComposer(
            $db: $db,
            $table: $db.activeWorkoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActiveWorkoutExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutExercisesTable> {
  $$ActiveWorkoutExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActiveWorkoutSessionsTableOrderingComposer get sessionId {
    final $$ActiveWorkoutSessionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.activeWorkoutSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutSessionsTableOrderingComposer(
                $db: $db,
                $table: $db.activeWorkoutSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActiveWorkoutExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutExercisesTable> {
  $$ActiveWorkoutExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => column,
  );

  $$ActiveWorkoutSessionsTableAnnotationComposer get sessionId {
    final $$ActiveWorkoutSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.activeWorkoutSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.activeWorkoutSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> activeWorkoutSetsRefs<T extends Object>(
    Expression<T> Function($$ActiveWorkoutSetsTableAnnotationComposer a) f,
  ) {
    final $$ActiveWorkoutSetsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.activeWorkoutSets,
          getReferencedColumn: (t) => t.workoutExerciseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutSetsTableAnnotationComposer(
                $db: $db,
                $table: $db.activeWorkoutSets,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ActiveWorkoutExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveWorkoutExercisesTable,
          ActiveWorkoutExercise,
          $$ActiveWorkoutExercisesTableFilterComposer,
          $$ActiveWorkoutExercisesTableOrderingComposer,
          $$ActiveWorkoutExercisesTableAnnotationComposer,
          $$ActiveWorkoutExercisesTableCreateCompanionBuilder,
          $$ActiveWorkoutExercisesTableUpdateCompanionBuilder,
          (ActiveWorkoutExercise, $$ActiveWorkoutExercisesTableReferences),
          ActiveWorkoutExercise,
          PrefetchHooks Function({bool sessionId, bool activeWorkoutSetsRefs})
        > {
  $$ActiveWorkoutExercisesTableTableManager(
    _$AppDatabase db,
    $ActiveWorkoutExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveWorkoutExercisesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ActiveWorkoutExercisesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ActiveWorkoutExercisesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseData = const Value.absent(),
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutExercisesCompanion(
                id: id,
                sessionId: sessionId,
                exerciseData: exerciseData,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String exerciseData,
                required int exerciseOrder,
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutExercisesCompanion.insert(
                id: id,
                sessionId: sessionId,
                exerciseData: exerciseData,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ActiveWorkoutExercisesTable,
                    ActiveWorkoutExercise
                  >(table),
                  $$ActiveWorkoutExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sessionId = false, activeWorkoutSetsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (activeWorkoutSetsRefs) db.activeWorkoutSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable:
                                $$ActiveWorkoutExercisesTableReferences
                                    ._sessionIdTable(db),
                            referencedColumn:
                                $$ActiveWorkoutExercisesTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (activeWorkoutSetsRefs)
                        await $_getPrefetchedDataByColumns<
                          ActiveWorkoutExercise,
                          $ActiveWorkoutExercisesTable,
                          ActiveWorkoutSet,
                          $ActiveWorkoutSetsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ActiveWorkoutExercisesTableReferences
                                  ._activeWorkoutSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActiveWorkoutExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).activeWorkoutSetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'workout_exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ActiveWorkoutExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveWorkoutExercisesTable,
      ActiveWorkoutExercise,
      $$ActiveWorkoutExercisesTableFilterComposer,
      $$ActiveWorkoutExercisesTableOrderingComposer,
      $$ActiveWorkoutExercisesTableAnnotationComposer,
      $$ActiveWorkoutExercisesTableCreateCompanionBuilder,
      $$ActiveWorkoutExercisesTableUpdateCompanionBuilder,
      (ActiveWorkoutExercise, $$ActiveWorkoutExercisesTableReferences),
      ActiveWorkoutExercise,
      PrefetchHooks Function({bool sessionId, bool activeWorkoutSetsRefs})
    >;
typedef $$ActiveWorkoutSetsTableCreateCompanionBuilder =
    ActiveWorkoutSetsCompanion Function({
      required String id,
      required String workoutExerciseId,
      required int setNumber,
      required double weight,
      required int reps,
      required bool isCompleted,
      Value<int> rowid,
    });
typedef $$ActiveWorkoutSetsTableUpdateCompanionBuilder =
    ActiveWorkoutSetsCompanion Function({
      Value<String> id,
      Value<String> workoutExerciseId,
      Value<int> setNumber,
      Value<double> weight,
      Value<int> reps,
      Value<bool> isCompleted,
      Value<int> rowid,
    });

final class $$ActiveWorkoutSetsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ActiveWorkoutSetsTable,
          ActiveWorkoutSet
        > {
  $$ActiveWorkoutSetsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ActiveWorkoutExercisesTable _workoutExerciseIdTable(
    _$AppDatabase db,
  ) => db.activeWorkoutExercises.createAlias(
    'active_workout_sets__workout_exercise_id__active_workout_exercises__id',
  );

  $$ActiveWorkoutExercisesTableProcessedTableManager get workoutExerciseId {
    final $_column = $_itemColumn<String>('workout_exercise_id')!;

    final manager = $$ActiveWorkoutExercisesTableTableManager(
      $_db,
      $_db.activeWorkoutExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ActiveWorkoutSetsTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSetsTable> {
  $$ActiveWorkoutSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  $$ActiveWorkoutExercisesTableFilterComposer get workoutExerciseId {
    final $$ActiveWorkoutExercisesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.workoutExerciseId,
          referencedTable: $db.activeWorkoutExercises,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutExercisesTableFilterComposer(
                $db: $db,
                $table: $db.activeWorkoutExercises,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActiveWorkoutSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSetsTable> {
  $$ActiveWorkoutSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActiveWorkoutExercisesTableOrderingComposer get workoutExerciseId {
    final $$ActiveWorkoutExercisesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.workoutExerciseId,
          referencedTable: $db.activeWorkoutExercises,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutExercisesTableOrderingComposer(
                $db: $db,
                $table: $db.activeWorkoutExercises,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActiveWorkoutSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveWorkoutSetsTable> {
  $$ActiveWorkoutSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  $$ActiveWorkoutExercisesTableAnnotationComposer get workoutExerciseId {
    final $$ActiveWorkoutExercisesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.workoutExerciseId,
          referencedTable: $db.activeWorkoutExercises,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActiveWorkoutExercisesTableAnnotationComposer(
                $db: $db,
                $table: $db.activeWorkoutExercises,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActiveWorkoutSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveWorkoutSetsTable,
          ActiveWorkoutSet,
          $$ActiveWorkoutSetsTableFilterComposer,
          $$ActiveWorkoutSetsTableOrderingComposer,
          $$ActiveWorkoutSetsTableAnnotationComposer,
          $$ActiveWorkoutSetsTableCreateCompanionBuilder,
          $$ActiveWorkoutSetsTableUpdateCompanionBuilder,
          (ActiveWorkoutSet, $$ActiveWorkoutSetsTableReferences),
          ActiveWorkoutSet,
          PrefetchHooks Function({bool workoutExerciseId})
        > {
  $$ActiveWorkoutSetsTableTableManager(
    _$AppDatabase db,
    $ActiveWorkoutSetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveWorkoutSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveWorkoutSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveWorkoutSetsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workoutExerciseId = const Value.absent(),
                Value<int> setNumber = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutSetsCompanion(
                id: id,
                workoutExerciseId: workoutExerciseId,
                setNumber: setNumber,
                weight: weight,
                reps: reps,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workoutExerciseId,
                required int setNumber,
                required double weight,
                required int reps,
                required bool isCompleted,
                Value<int> rowid = const Value.absent(),
              }) => ActiveWorkoutSetsCompanion.insert(
                id: id,
                workoutExerciseId: workoutExerciseId,
                setNumber: setNumber,
                weight: weight,
                reps: reps,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActiveWorkoutSetsTable, ActiveWorkoutSet>(table),
                  $$ActiveWorkoutSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workoutExerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workoutExerciseId,
                        referencedTable: $$ActiveWorkoutSetsTableReferences
                            ._workoutExerciseIdTable(db),
                        referencedColumn: $$ActiveWorkoutSetsTableReferences
                            ._workoutExerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ActiveWorkoutSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveWorkoutSetsTable,
      ActiveWorkoutSet,
      $$ActiveWorkoutSetsTableFilterComposer,
      $$ActiveWorkoutSetsTableOrderingComposer,
      $$ActiveWorkoutSetsTableAnnotationComposer,
      $$ActiveWorkoutSetsTableCreateCompanionBuilder,
      $$ActiveWorkoutSetsTableUpdateCompanionBuilder,
      (ActiveWorkoutSet, $$ActiveWorkoutSetsTableReferences),
      ActiveWorkoutSet,
      PrefetchHooks Function({bool workoutExerciseId})
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      required String id,
      required String name,
      Value<String?> email,
      Value<int?> age,
      Value<double?> weight,
      Value<double?> height,
      Value<String?> fitnessGoal,
      Value<String?> gender,
      Value<String?> avatarPath,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> email,
      Value<int?> age,
      Value<double?> weight,
      Value<double?> height,
      Value<String?> fitnessGoal,
      Value<String?> gender,
      Value<String?> avatarPath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<double> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<double?> height = const Value.absent(),
                Value<String?> fitnessGoal = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                name: name,
                email: email,
                age: age,
                weight: weight,
                height: height,
                fitnessGoal: fitnessGoal,
                gender: gender,
                avatarPath: avatarPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> email = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<double?> height = const Value.absent(),
                Value<String?> fitnessGoal = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                name: name,
                email: email,
                age: age,
                weight: weight,
                height: height,
                fitnessGoal: fitnessGoal,
                gender: gender,
                avatarPath: avatarPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$TrainingCoursesTableCreateCompanionBuilder =
    TrainingCoursesCompanion Function({
      required String id,
      required String name,
      required int durationDays,
      Value<String> status,
      required DateTime createdAt,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$TrainingCoursesTableUpdateCompanionBuilder =
    TrainingCoursesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> durationDays,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

final class $$TrainingCoursesTableReferences
    extends
        BaseReferences<_$AppDatabase, $TrainingCoursesTable, TrainingCourse> {
  $$TrainingCoursesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CourseDaysTable, List<CourseDay>>
  _courseDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseDays,
    aliasName: 'training_courses__id__course_days__course_id',
  );

  $$CourseDaysTableProcessedTableManager get courseDaysRefs {
    final manager = $$CourseDaysTableTableManager(
      $_db,
      $_db.courseDays,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingCoursesTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingCoursesTable> {
  $$TrainingCoursesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> courseDaysRefs(
    Expression<bool> Function($$CourseDaysTableFilterComposer f) f,
  ) {
    final $$CourseDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseDays,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseDaysTableFilterComposer(
            $db: $db,
            $table: $db.courseDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingCoursesTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingCoursesTable> {
  $$TrainingCoursesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingCoursesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingCoursesTable> {
  $$TrainingCoursesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  Expression<T> courseDaysRefs<T extends Object>(
    Expression<T> Function($$CourseDaysTableAnnotationComposer a) f,
  ) {
    final $$CourseDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseDays,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.courseDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingCoursesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingCoursesTable,
          TrainingCourse,
          $$TrainingCoursesTableFilterComposer,
          $$TrainingCoursesTableOrderingComposer,
          $$TrainingCoursesTableAnnotationComposer,
          $$TrainingCoursesTableCreateCompanionBuilder,
          $$TrainingCoursesTableUpdateCompanionBuilder,
          (TrainingCourse, $$TrainingCoursesTableReferences),
          TrainingCourse,
          PrefetchHooks Function({bool courseDaysRefs})
        > {
  $$TrainingCoursesTableTableManager(
    _$AppDatabase db,
    $TrainingCoursesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingCoursesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingCoursesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingCoursesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> durationDays = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingCoursesCompanion(
                id: id,
                name: name,
                durationDays: durationDays,
                status: status,
                createdAt: createdAt,
                startedAt: startedAt,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int durationDays,
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingCoursesCompanion.insert(
                id: id,
                name: name,
                durationDays: durationDays,
                status: status,
                createdAt: createdAt,
                startedAt: startedAt,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingCoursesTable, TrainingCourse>(table),
                  $$TrainingCoursesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseDaysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (courseDaysRefs) db.courseDays],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseDaysRefs)
                    await $_getPrefetchedDataByColumns<
                      TrainingCourse,
                      $TrainingCoursesTable,
                      CourseDay,
                      $CourseDaysTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingCoursesTableReferences
                          ._courseDaysRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingCoursesTableReferences(
                            db,
                            table,
                            p0,
                          ).courseDaysRefs,
                      currentColumn: 'id',
                      referencedColumn: 'course_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingCoursesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingCoursesTable,
      TrainingCourse,
      $$TrainingCoursesTableFilterComposer,
      $$TrainingCoursesTableOrderingComposer,
      $$TrainingCoursesTableAnnotationComposer,
      $$TrainingCoursesTableCreateCompanionBuilder,
      $$TrainingCoursesTableUpdateCompanionBuilder,
      (TrainingCourse, $$TrainingCoursesTableReferences),
      TrainingCourse,
      PrefetchHooks Function({bool courseDaysRefs})
    >;
typedef $$CourseDaysTableCreateCompanionBuilder = CourseDaysCompanion Function({
  required String id,
  required String courseId,
  required int dayOrder,
  required String name,
  Value<bool> isRestDay,
  Value<int> rowid,
});
typedef $$CourseDaysTableUpdateCompanionBuilder = CourseDaysCompanion Function({
  Value<String> id,
  Value<String> courseId,
  Value<int> dayOrder,
  Value<String> name,
  Value<bool> isRestDay,
  Value<int> rowid,
});

final class $$CourseDaysTableReferences
    extends BaseReferences<_$AppDatabase, $CourseDaysTable, CourseDay> {
  $$CourseDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TrainingCoursesTable _courseIdTable(_$AppDatabase db) => db
      .trainingCourses
      .createAlias('course_days__course_id__training_courses__id');

  $$TrainingCoursesTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<String>('course_id')!;

    final manager = $$TrainingCoursesTableTableManager(
      $_db,
      $_db.trainingCourses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CourseExercisesTable, List<CourseExercise>>
  _courseExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseExercises,
    aliasName: 'course_days__id__course_exercises__course_day_id',
  );

  $$CourseExercisesTableProcessedTableManager get courseExercisesRefs {
    final manager = $$CourseExercisesTableTableManager(
      $_db,
      $_db.courseExercises,
    ).filter((f) => f.courseDayId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _courseExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseDaysTableFilterComposer
    extends Composer<_$AppDatabase, $CourseDaysTable> {
  $$CourseDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayOrder => $composableBuilder(
    column: $table.dayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRestDay => $composableBuilder(
    column: $table.isRestDay,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingCoursesTableFilterComposer get courseId {
    final $$TrainingCoursesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.trainingCourses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingCoursesTableFilterComposer(
            $db: $db,
            $table: $db.trainingCourses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> courseExercisesRefs(
    Expression<bool> Function($$CourseExercisesTableFilterComposer f) f,
  ) {
    final $$CourseExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseExercises,
      getReferencedColumn: (t) => t.courseDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExercisesTableFilterComposer(
            $db: $db,
            $table: $db.courseExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseDaysTable> {
  $$CourseDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOrder => $composableBuilder(
    column: $table.dayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRestDay => $composableBuilder(
    column: $table.isRestDay,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingCoursesTableOrderingComposer get courseId {
    final $$TrainingCoursesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.trainingCourses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingCoursesTableOrderingComposer(
            $db: $db,
            $table: $db.trainingCourses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseDaysTable> {
  $$CourseDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dayOrder =>
      $composableBuilder(column: $table.dayOrder, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isRestDay =>
      $composableBuilder(column: $table.isRestDay, builder: (column) => column);

  $$TrainingCoursesTableAnnotationComposer get courseId {
    final $$TrainingCoursesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.trainingCourses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingCoursesTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingCourses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> courseExercisesRefs<T extends Object>(
    Expression<T> Function($$CourseExercisesTableAnnotationComposer a) f,
  ) {
    final $$CourseExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseExercises,
      getReferencedColumn: (t) => t.courseDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.courseExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseDaysTable,
          CourseDay,
          $$CourseDaysTableFilterComposer,
          $$CourseDaysTableOrderingComposer,
          $$CourseDaysTableAnnotationComposer,
          $$CourseDaysTableCreateCompanionBuilder,
          $$CourseDaysTableUpdateCompanionBuilder,
          (CourseDay, $$CourseDaysTableReferences),
          CourseDay,
          PrefetchHooks Function({bool courseId, bool courseExercisesRefs})
        > {
  $$CourseDaysTableTableManager(_$AppDatabase db, $CourseDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> courseId = const Value.absent(),
                Value<int> dayOrder = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isRestDay = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseDaysCompanion(
                id: id,
                courseId: courseId,
                dayOrder: dayOrder,
                name: name,
                isRestDay: isRestDay,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String courseId,
                required int dayOrder,
                required String name,
                Value<bool> isRestDay = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseDaysCompanion.insert(
                id: id,
                courseId: courseId,
                dayOrder: dayOrder,
                name: name,
                isRestDay: isRestDay,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseDaysTable, CourseDay>(table),
                  $$CourseDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({courseId = false, courseExercisesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (courseExercisesRefs) db.courseExercises,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$CourseDaysTableReferences
                                ._courseIdTable(db),
                            referencedColumn: $$CourseDaysTableReferences
                                ._courseIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (courseExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseDay,
                          $CourseDaysTable,
                          CourseExercise,
                          $CourseExercisesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseDaysTableReferences
                              ._courseExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseDaysTableReferences(
                                db,
                                table,
                                p0,
                              ).courseExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_day_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CourseDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseDaysTable,
      CourseDay,
      $$CourseDaysTableFilterComposer,
      $$CourseDaysTableOrderingComposer,
      $$CourseDaysTableAnnotationComposer,
      $$CourseDaysTableCreateCompanionBuilder,
      $$CourseDaysTableUpdateCompanionBuilder,
      (CourseDay, $$CourseDaysTableReferences),
      CourseDay,
      PrefetchHooks Function({bool courseId, bool courseExercisesRefs})
    >;
typedef $$CourseExercisesTableCreateCompanionBuilder =
    CourseExercisesCompanion Function({
      required String id,
      required String courseDayId,
      required String exerciseId,
      required String exerciseData,
      required int exerciseOrder,
      Value<int> rowid,
    });
typedef $$CourseExercisesTableUpdateCompanionBuilder =
    CourseExercisesCompanion Function({
      Value<String> id,
      Value<String> courseDayId,
      Value<String> exerciseId,
      Value<String> exerciseData,
      Value<int> exerciseOrder,
      Value<int> rowid,
    });

final class $$CourseExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $CourseExercisesTable, CourseExercise> {
  $$CourseExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseDaysTable _courseDayIdTable(_$AppDatabase db) => db.courseDays
      .createAlias('course_exercises__course_day_id__course_days__id');

  $$CourseDaysTableProcessedTableManager get courseDayId {
    final $_column = $_itemColumn<String>('course_day_id')!;

    final manager = $$CourseDaysTableTableManager(
      $_db,
      $_db.courseDays,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseDayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CourseExerciseSetsTable, List<CourseExerciseSet>>
  _courseExerciseSetsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.courseExerciseSets,
        aliasName:
            'course_exercises__id__course_exercise_sets__course_exercise_id',
      );

  $$CourseExerciseSetsTableProcessedTableManager get courseExerciseSetsRefs {
    final manager =
        $$CourseExerciseSetsTableTableManager(
          $_db,
          $_db.courseExerciseSets,
        ).filter(
          (f) => f.courseExerciseId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _courseExerciseSetsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $CourseExercisesTable> {
  $$CourseExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseDaysTableFilterComposer get courseDayId {
    final $$CourseDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseDayId,
      referencedTable: $db.courseDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseDaysTableFilterComposer(
            $db: $db,
            $table: $db.courseDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> courseExerciseSetsRefs(
    Expression<bool> Function($$CourseExerciseSetsTableFilterComposer f) f,
  ) {
    final $$CourseExerciseSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseExerciseSets,
      getReferencedColumn: (t) => t.courseExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExerciseSetsTableFilterComposer(
            $db: $db,
            $table: $db.courseExerciseSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseExercisesTable> {
  $$CourseExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseDaysTableOrderingComposer get courseDayId {
    final $$CourseDaysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseDayId,
      referencedTable: $db.courseDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseDaysTableOrderingComposer(
            $db: $db,
            $table: $db.courseDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseExercisesTable> {
  $$CourseExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exerciseData => $composableBuilder(
    column: $table.exerciseData,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => column,
  );

  $$CourseDaysTableAnnotationComposer get courseDayId {
    final $$CourseDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseDayId,
      referencedTable: $db.courseDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.courseDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> courseExerciseSetsRefs<T extends Object>(
    Expression<T> Function($$CourseExerciseSetsTableAnnotationComposer a) f,
  ) {
    final $$CourseExerciseSetsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.courseExerciseSets,
          getReferencedColumn: (t) => t.courseExerciseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CourseExerciseSetsTableAnnotationComposer(
                $db: $db,
                $table: $db.courseExerciseSets,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CourseExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseExercisesTable,
          CourseExercise,
          $$CourseExercisesTableFilterComposer,
          $$CourseExercisesTableOrderingComposer,
          $$CourseExercisesTableAnnotationComposer,
          $$CourseExercisesTableCreateCompanionBuilder,
          $$CourseExercisesTableUpdateCompanionBuilder,
          (CourseExercise, $$CourseExercisesTableReferences),
          CourseExercise,
          PrefetchHooks Function({
            bool courseDayId,
            bool courseExerciseSetsRefs,
          })
        > {
  $$CourseExercisesTableTableManager(
    _$AppDatabase db,
    $CourseExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> courseDayId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String> exerciseData = const Value.absent(),
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseExercisesCompanion(
                id: id,
                courseDayId: courseDayId,
                exerciseId: exerciseId,
                exerciseData: exerciseData,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String courseDayId,
                required String exerciseId,
                required String exerciseData,
                required int exerciseOrder,
                Value<int> rowid = const Value.absent(),
              }) => CourseExercisesCompanion.insert(
                id: id,
                courseDayId: courseDayId,
                exerciseId: exerciseId,
                exerciseData: exerciseData,
                exerciseOrder: exerciseOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseExercisesTable, CourseExercise>(table),
                  $$CourseExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({courseDayId = false, courseExerciseSetsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (courseExerciseSetsRefs) db.courseExerciseSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseDayId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseDayId,
                            referencedTable: $$CourseExercisesTableReferences
                                ._courseDayIdTable(db),
                            referencedColumn: $$CourseExercisesTableReferences
                                ._courseDayIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (courseExerciseSetsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseExercise,
                          $CourseExercisesTable,
                          CourseExerciseSet,
                          $CourseExerciseSetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseExercisesTableReferences
                              ._courseExerciseSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).courseExerciseSetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CourseExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseExercisesTable,
      CourseExercise,
      $$CourseExercisesTableFilterComposer,
      $$CourseExercisesTableOrderingComposer,
      $$CourseExercisesTableAnnotationComposer,
      $$CourseExercisesTableCreateCompanionBuilder,
      $$CourseExercisesTableUpdateCompanionBuilder,
      (CourseExercise, $$CourseExercisesTableReferences),
      CourseExercise,
      PrefetchHooks Function({bool courseDayId, bool courseExerciseSetsRefs})
    >;
typedef $$CourseExerciseSetsTableCreateCompanionBuilder =
    CourseExerciseSetsCompanion Function({
      required String id,
      required String courseExerciseId,
      required int setNumber,
      Value<double> targetWeight,
      required int targetReps,
      Value<int> rowid,
    });
typedef $$CourseExerciseSetsTableUpdateCompanionBuilder =
    CourseExerciseSetsCompanion Function({
      Value<String> id,
      Value<String> courseExerciseId,
      Value<int> setNumber,
      Value<double> targetWeight,
      Value<int> targetReps,
      Value<int> rowid,
    });

final class $$CourseExerciseSetsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CourseExerciseSetsTable,
          CourseExerciseSet
        > {
  $$CourseExerciseSetsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseExercisesTable _courseExerciseIdTable(_$AppDatabase db) =>
      db.courseExercises.createAlias(
        'course_exercise_sets__course_exercise_id__course_exercises__id',
      );

  $$CourseExercisesTableProcessedTableManager get courseExerciseId {
    final $_column = $_itemColumn<String>('course_exercise_id')!;

    final manager = $$CourseExercisesTableTableManager(
      $_db,
      $_db.courseExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CourseExerciseSetsTableFilterComposer
    extends Composer<_$AppDatabase, $CourseExerciseSetsTable> {
  $$CourseExerciseSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseExercisesTableFilterComposer get courseExerciseId {
    final $$CourseExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseExerciseId,
      referencedTable: $db.courseExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExercisesTableFilterComposer(
            $db: $db,
            $table: $db.courseExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseExerciseSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseExerciseSetsTable> {
  $$CourseExerciseSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseExercisesTableOrderingComposer get courseExerciseId {
    final $$CourseExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseExerciseId,
      referencedTable: $db.courseExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.courseExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseExerciseSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseExerciseSetsTable> {
  $$CourseExerciseSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<double> get targetWeight => $composableBuilder(
    column: $table.targetWeight,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => column,
  );

  $$CourseExercisesTableAnnotationComposer get courseExerciseId {
    final $$CourseExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseExerciseId,
      referencedTable: $db.courseExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.courseExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseExerciseSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseExerciseSetsTable,
          CourseExerciseSet,
          $$CourseExerciseSetsTableFilterComposer,
          $$CourseExerciseSetsTableOrderingComposer,
          $$CourseExerciseSetsTableAnnotationComposer,
          $$CourseExerciseSetsTableCreateCompanionBuilder,
          $$CourseExerciseSetsTableUpdateCompanionBuilder,
          (CourseExerciseSet, $$CourseExerciseSetsTableReferences),
          CourseExerciseSet,
          PrefetchHooks Function({bool courseExerciseId})
        > {
  $$CourseExerciseSetsTableTableManager(
    _$AppDatabase db,
    $CourseExerciseSetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseExerciseSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseExerciseSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseExerciseSetsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> courseExerciseId = const Value.absent(),
                Value<int> setNumber = const Value.absent(),
                Value<double> targetWeight = const Value.absent(),
                Value<int> targetReps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseExerciseSetsCompanion(
                id: id,
                courseExerciseId: courseExerciseId,
                setNumber: setNumber,
                targetWeight: targetWeight,
                targetReps: targetReps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String courseExerciseId,
                required int setNumber,
                Value<double> targetWeight = const Value.absent(),
                required int targetReps,
                Value<int> rowid = const Value.absent(),
              }) => CourseExerciseSetsCompanion.insert(
                id: id,
                courseExerciseId: courseExerciseId,
                setNumber: setNumber,
                targetWeight: targetWeight,
                targetReps: targetReps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseExerciseSetsTable, CourseExerciseSet>(
                    table,
                  ),
                  $$CourseExerciseSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (courseExerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.courseExerciseId,
                        referencedTable: $$CourseExerciseSetsTableReferences
                            ._courseExerciseIdTable(db),
                        referencedColumn: $$CourseExerciseSetsTableReferences
                            ._courseExerciseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CourseExerciseSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseExerciseSetsTable,
      CourseExerciseSet,
      $$CourseExerciseSetsTableFilterComposer,
      $$CourseExerciseSetsTableOrderingComposer,
      $$CourseExerciseSetsTableAnnotationComposer,
      $$CourseExerciseSetsTableCreateCompanionBuilder,
      $$CourseExerciseSetsTableUpdateCompanionBuilder,
      (CourseExerciseSet, $$CourseExerciseSetsTableReferences),
      CourseExerciseSet,
      PrefetchHooks Function({bool courseExerciseId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$WorkoutExercisesTableTableManager get workoutExercises =>
      $$WorkoutExercisesTableTableManager(_db, _db.workoutExercises);
  $$WorkoutSetsTableTableManager get workoutSets =>
      $$WorkoutSetsTableTableManager(_db, _db.workoutSets);
  $$TrainingProgramsTableTableManager get trainingPrograms =>
      $$TrainingProgramsTableTableManager(_db, _db.trainingPrograms);
  $$ProgramExercisesTableTableManager get programExercises =>
      $$ProgramExercisesTableTableManager(_db, _db.programExercises);
  $$ProgramSetsTableTableManager get programSets =>
      $$ProgramSetsTableTableManager(_db, _db.programSets);
  $$TrainingCycleTableTableManager get trainingCycle =>
      $$TrainingCycleTableTableManager(_db, _db.trainingCycle);
  $$ActiveWorkoutSessionsTableTableManager get activeWorkoutSessions =>
      $$ActiveWorkoutSessionsTableTableManager(_db, _db.activeWorkoutSessions);
  $$ActiveWorkoutExercisesTableTableManager get activeWorkoutExercises =>
      $$ActiveWorkoutExercisesTableTableManager(
        _db,
        _db.activeWorkoutExercises,
      );
  $$ActiveWorkoutSetsTableTableManager get activeWorkoutSets =>
      $$ActiveWorkoutSetsTableTableManager(_db, _db.activeWorkoutSets);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$TrainingCoursesTableTableManager get trainingCourses =>
      $$TrainingCoursesTableTableManager(_db, _db.trainingCourses);
  $$CourseDaysTableTableManager get courseDays =>
      $$CourseDaysTableTableManager(_db, _db.courseDays);
  $$CourseExercisesTableTableManager get courseExercises =>
      $$CourseExercisesTableTableManager(_db, _db.courseExercises);
  $$CourseExerciseSetsTableTableManager get courseExerciseSets =>
      $$CourseExerciseSetsTableTableManager(_db, _db.courseExerciseSets);
}
