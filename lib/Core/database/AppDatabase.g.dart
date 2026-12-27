// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AppDatabase.dart';

// ignore_for_file: type=lint
class $ClassTableTable extends ClassTable
    with TableInfo<$ClassTableTable, ClassTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _salaryPerStudentMeta = const VerificationMeta(
    'salaryPerStudent',
  );
  @override
  late final GeneratedColumn<int> salaryPerStudent = GeneratedColumn<int>(
    'salary_per_student',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _whatsAppGroupMeta = const VerificationMeta(
    'whatsAppGroup',
  );
  @override
  late final GeneratedColumn<String> whatsAppGroup = GeneratedColumn<String>(
    'whats_app_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    salaryPerStudent,
    whatsAppGroup,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'class_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('salary_per_student')) {
      context.handle(
        _salaryPerStudentMeta,
        salaryPerStudent.isAcceptableOrUnknown(
          data['salary_per_student']!,
          _salaryPerStudentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_salaryPerStudentMeta);
    }
    if (data.containsKey('whats_app_group')) {
      context.handle(
        _whatsAppGroupMeta,
        whatsAppGroup.isAcceptableOrUnknown(
          data['whats_app_group']!,
          _whatsAppGroupMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_whatsAppGroupMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClassTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      salaryPerStudent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_per_student'],
      )!,
      whatsAppGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}whats_app_group'],
      )!,
    );
  }

  @override
  $ClassTableTable createAlias(String alias) {
    return $ClassTableTable(attachedDatabase, alias);
  }
}

class ClassTableData extends DataClass implements Insertable<ClassTableData> {
  final int id;
  final String name;
  final int salaryPerStudent;
  final String whatsAppGroup;
  const ClassTableData({
    required this.id,
    required this.name,
    required this.salaryPerStudent,
    required this.whatsAppGroup,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['salary_per_student'] = Variable<int>(salaryPerStudent);
    map['whats_app_group'] = Variable<String>(whatsAppGroup);
    return map;
  }

  ClassTableCompanion toCompanion(bool nullToAbsent) {
    return ClassTableCompanion(
      id: Value(id),
      name: Value(name),
      salaryPerStudent: Value(salaryPerStudent),
      whatsAppGroup: Value(whatsAppGroup),
    );
  }

  factory ClassTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      salaryPerStudent: serializer.fromJson<int>(json['salaryPerStudent']),
      whatsAppGroup: serializer.fromJson<String>(json['whatsAppGroup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'salaryPerStudent': serializer.toJson<int>(salaryPerStudent),
      'whatsAppGroup': serializer.toJson<String>(whatsAppGroup),
    };
  }

  ClassTableData copyWith({
    int? id,
    String? name,
    int? salaryPerStudent,
    String? whatsAppGroup,
  }) => ClassTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    salaryPerStudent: salaryPerStudent ?? this.salaryPerStudent,
    whatsAppGroup: whatsAppGroup ?? this.whatsAppGroup,
  );
  ClassTableData copyWithCompanion(ClassTableCompanion data) {
    return ClassTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      salaryPerStudent: data.salaryPerStudent.present
          ? data.salaryPerStudent.value
          : this.salaryPerStudent,
      whatsAppGroup: data.whatsAppGroup.present
          ? data.whatsAppGroup.value
          : this.whatsAppGroup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('salaryPerStudent: $salaryPerStudent, ')
          ..write('whatsAppGroup: $whatsAppGroup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, salaryPerStudent, whatsAppGroup);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.salaryPerStudent == this.salaryPerStudent &&
          other.whatsAppGroup == this.whatsAppGroup);
}

class ClassTableCompanion extends UpdateCompanion<ClassTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> salaryPerStudent;
  final Value<String> whatsAppGroup;
  const ClassTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.salaryPerStudent = const Value.absent(),
    this.whatsAppGroup = const Value.absent(),
  });
  ClassTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int salaryPerStudent,
    required String whatsAppGroup,
  }) : name = Value(name),
       salaryPerStudent = Value(salaryPerStudent),
       whatsAppGroup = Value(whatsAppGroup);
  static Insertable<ClassTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? salaryPerStudent,
    Expression<String>? whatsAppGroup,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (salaryPerStudent != null) 'salary_per_student': salaryPerStudent,
      if (whatsAppGroup != null) 'whats_app_group': whatsAppGroup,
    });
  }

  ClassTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? salaryPerStudent,
    Value<String>? whatsAppGroup,
  }) {
    return ClassTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      salaryPerStudent: salaryPerStudent ?? this.salaryPerStudent,
      whatsAppGroup: whatsAppGroup ?? this.whatsAppGroup,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (salaryPerStudent.present) {
      map['salary_per_student'] = Variable<int>(salaryPerStudent.value);
    }
    if (whatsAppGroup.present) {
      map['whats_app_group'] = Variable<String>(whatsAppGroup.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('salaryPerStudent: $salaryPerStudent, ')
          ..write('whatsAppGroup: $whatsAppGroup')
          ..write(')'))
        .toString();
  }
}

class $StudentTableTable extends StudentTable
    with TableInfo<$StudentTableTable, StudentTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentNameMeta = const VerificationMeta(
    'parentName',
  );
  @override
  late final GeneratedColumn<String> parentName = GeneratedColumn<String>(
    'parent_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentPhoneNumberMeta = const VerificationMeta(
    'parentPhoneNumber',
  );
  @override
  late final GeneratedColumn<String> parentPhoneNumber =
      GeneratedColumn<String>(
        'parent_phone_number',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _classIdMeta = const VerificationMeta(
    'classId',
  );
  @override
  late final GeneratedColumn<int> classId = GeneratedColumn<int>(
    'class_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES class_table (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phoneNumber,
    parentName,
    gender,
    parentPhoneNumber,
    classId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('parent_name')) {
      context.handle(
        _parentNameMeta,
        parentName.isAcceptableOrUnknown(data['parent_name']!, _parentNameMeta),
      );
    } else if (isInserting) {
      context.missing(_parentNameMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('parent_phone_number')) {
      context.handle(
        _parentPhoneNumberMeta,
        parentPhoneNumber.isAcceptableOrUnknown(
          data['parent_phone_number']!,
          _parentPhoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parentPhoneNumberMeta);
    }
    if (data.containsKey('class_id')) {
      context.handle(
        _classIdMeta,
        classId.isAcceptableOrUnknown(data['class_id']!, _classIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      parentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_name'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      parentPhoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_phone_number'],
      )!,
      classId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}class_id'],
      ),
    );
  }

  @override
  $StudentTableTable createAlias(String alias) {
    return $StudentTableTable(attachedDatabase, alias);
  }
}

class StudentTableData extends DataClass
    implements Insertable<StudentTableData> {
  final int id;
  final String name;
  final String phoneNumber;
  final String parentName;
  final String gender;
  final String parentPhoneNumber;
  final int? classId;
  const StudentTableData({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.parentName,
    required this.gender,
    required this.parentPhoneNumber,
    this.classId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['phone_number'] = Variable<String>(phoneNumber);
    map['parent_name'] = Variable<String>(parentName);
    map['gender'] = Variable<String>(gender);
    map['parent_phone_number'] = Variable<String>(parentPhoneNumber);
    if (!nullToAbsent || classId != null) {
      map['class_id'] = Variable<int>(classId);
    }
    return map;
  }

  StudentTableCompanion toCompanion(bool nullToAbsent) {
    return StudentTableCompanion(
      id: Value(id),
      name: Value(name),
      phoneNumber: Value(phoneNumber),
      parentName: Value(parentName),
      gender: Value(gender),
      parentPhoneNumber: Value(parentPhoneNumber),
      classId: classId == null && nullToAbsent
          ? const Value.absent()
          : Value(classId),
    );
  }

  factory StudentTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      parentName: serializer.fromJson<String>(json['parentName']),
      gender: serializer.fromJson<String>(json['gender']),
      parentPhoneNumber: serializer.fromJson<String>(json['parentPhoneNumber']),
      classId: serializer.fromJson<int?>(json['classId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'parentName': serializer.toJson<String>(parentName),
      'gender': serializer.toJson<String>(gender),
      'parentPhoneNumber': serializer.toJson<String>(parentPhoneNumber),
      'classId': serializer.toJson<int?>(classId),
    };
  }

  StudentTableData copyWith({
    int? id,
    String? name,
    String? phoneNumber,
    String? parentName,
    String? gender,
    String? parentPhoneNumber,
    Value<int?> classId = const Value.absent(),
  }) => StudentTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    parentName: parentName ?? this.parentName,
    gender: gender ?? this.gender,
    parentPhoneNumber: parentPhoneNumber ?? this.parentPhoneNumber,
    classId: classId.present ? classId.value : this.classId,
  );
  StudentTableData copyWithCompanion(StudentTableCompanion data) {
    return StudentTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      parentName: data.parentName.present
          ? data.parentName.value
          : this.parentName,
      gender: data.gender.present ? data.gender.value : this.gender,
      parentPhoneNumber: data.parentPhoneNumber.present
          ? data.parentPhoneNumber.value
          : this.parentPhoneNumber,
      classId: data.classId.present ? data.classId.value : this.classId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('parentName: $parentName, ')
          ..write('gender: $gender, ')
          ..write('parentPhoneNumber: $parentPhoneNumber, ')
          ..write('classId: $classId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    phoneNumber,
    parentName,
    gender,
    parentPhoneNumber,
    classId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.phoneNumber == this.phoneNumber &&
          other.parentName == this.parentName &&
          other.gender == this.gender &&
          other.parentPhoneNumber == this.parentPhoneNumber &&
          other.classId == this.classId);
}

class StudentTableCompanion extends UpdateCompanion<StudentTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> phoneNumber;
  final Value<String> parentName;
  final Value<String> gender;
  final Value<String> parentPhoneNumber;
  final Value<int?> classId;
  const StudentTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.parentName = const Value.absent(),
    this.gender = const Value.absent(),
    this.parentPhoneNumber = const Value.absent(),
    this.classId = const Value.absent(),
  });
  StudentTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String phoneNumber,
    required String parentName,
    required String gender,
    required String parentPhoneNumber,
    this.classId = const Value.absent(),
  }) : name = Value(name),
       phoneNumber = Value(phoneNumber),
       parentName = Value(parentName),
       gender = Value(gender),
       parentPhoneNumber = Value(parentPhoneNumber);
  static Insertable<StudentTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phoneNumber,
    Expression<String>? parentName,
    Expression<String>? gender,
    Expression<String>? parentPhoneNumber,
    Expression<int>? classId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (parentName != null) 'parent_name': parentName,
      if (gender != null) 'gender': gender,
      if (parentPhoneNumber != null) 'parent_phone_number': parentPhoneNumber,
      if (classId != null) 'class_id': classId,
    });
  }

  StudentTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? phoneNumber,
    Value<String>? parentName,
    Value<String>? gender,
    Value<String>? parentPhoneNumber,
    Value<int?>? classId,
  }) {
    return StudentTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      parentName: parentName ?? this.parentName,
      gender: gender ?? this.gender,
      parentPhoneNumber: parentPhoneNumber ?? this.parentPhoneNumber,
      classId: classId ?? this.classId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (parentName.present) {
      map['parent_name'] = Variable<String>(parentName.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (parentPhoneNumber.present) {
      map['parent_phone_number'] = Variable<String>(parentPhoneNumber.value);
    }
    if (classId.present) {
      map['class_id'] = Variable<int>(classId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('parentName: $parentName, ')
          ..write('gender: $gender, ')
          ..write('parentPhoneNumber: $parentPhoneNumber, ')
          ..write('classId: $classId')
          ..write(')'))
        .toString();
  }
}

class $LessonsTableTable extends LessonsTable
    with TableInfo<$LessonsTableTable, LessonsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _classIdMeta = const VerificationMeta(
    'classId',
  );
  @override
  late final GeneratedColumn<int> classId = GeneratedColumn<int>(
    'class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES class_table (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, classId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lessons_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('class_id')) {
      context.handle(
        _classIdMeta,
        classId.isAcceptableOrUnknown(data['class_id']!, _classIdMeta),
      );
    } else if (isInserting) {
      context.missing(_classIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LessonsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      classId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}class_id'],
      )!,
    );
  }

  @override
  $LessonsTableTable createAlias(String alias) {
    return $LessonsTableTable(attachedDatabase, alias);
  }
}

class LessonsTableData extends DataClass
    implements Insertable<LessonsTableData> {
  final int id;
  final DateTime date;
  final int classId;
  const LessonsTableData({
    required this.id,
    required this.date,
    required this.classId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['class_id'] = Variable<int>(classId);
    return map;
  }

  LessonsTableCompanion toCompanion(bool nullToAbsent) {
    return LessonsTableCompanion(
      id: Value(id),
      date: Value(date),
      classId: Value(classId),
    );
  }

  factory LessonsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonsTableData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      classId: serializer.fromJson<int>(json['classId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'classId': serializer.toJson<int>(classId),
    };
  }

  LessonsTableData copyWith({int? id, DateTime? date, int? classId}) =>
      LessonsTableData(
        id: id ?? this.id,
        date: date ?? this.date,
        classId: classId ?? this.classId,
      );
  LessonsTableData copyWithCompanion(LessonsTableCompanion data) {
    return LessonsTableData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      classId: data.classId.present ? data.classId.value : this.classId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonsTableData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('classId: $classId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, classId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonsTableData &&
          other.id == this.id &&
          other.date == this.date &&
          other.classId == this.classId);
}

class LessonsTableCompanion extends UpdateCompanion<LessonsTableData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> classId;
  const LessonsTableCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.classId = const Value.absent(),
  });
  LessonsTableCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required int classId,
  }) : date = Value(date),
       classId = Value(classId);
  static Insertable<LessonsTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? classId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (classId != null) 'class_id': classId,
    });
  }

  LessonsTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? classId,
  }) {
    return LessonsTableCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      classId: classId ?? this.classId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (classId.present) {
      map['class_id'] = Variable<int>(classId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonsTableCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('classId: $classId')
          ..write(')'))
        .toString();
  }
}

class $HomeworksTable extends Homeworks
    with TableInfo<$HomeworksTable, Homework> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HomeworksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<int> lessonId = GeneratedColumn<int>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lessons_table (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, lessonId, title];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'homeworks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Homework> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Homework map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Homework(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lesson_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
    );
  }

  @override
  $HomeworksTable createAlias(String alias) {
    return $HomeworksTable(attachedDatabase, alias);
  }
}

class Homework extends DataClass implements Insertable<Homework> {
  final int id;
  final int lessonId;
  final String title;
  const Homework({
    required this.id,
    required this.lessonId,
    required this.title,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lesson_id'] = Variable<int>(lessonId);
    map['title'] = Variable<String>(title);
    return map;
  }

  HomeworksCompanion toCompanion(bool nullToAbsent) {
    return HomeworksCompanion(
      id: Value(id),
      lessonId: Value(lessonId),
      title: Value(title),
    );
  }

  factory Homework.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Homework(
      id: serializer.fromJson<int>(json['id']),
      lessonId: serializer.fromJson<int>(json['lessonId']),
      title: serializer.fromJson<String>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lessonId': serializer.toJson<int>(lessonId),
      'title': serializer.toJson<String>(title),
    };
  }

  Homework copyWith({int? id, int? lessonId, String? title}) => Homework(
    id: id ?? this.id,
    lessonId: lessonId ?? this.lessonId,
    title: title ?? this.title,
  );
  Homework copyWithCompanion(HomeworksCompanion data) {
    return Homework(
      id: data.id.present ? data.id.value : this.id,
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Homework(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lessonId, title);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Homework &&
          other.id == this.id &&
          other.lessonId == this.lessonId &&
          other.title == this.title);
}

class HomeworksCompanion extends UpdateCompanion<Homework> {
  final Value<int> id;
  final Value<int> lessonId;
  final Value<String> title;
  const HomeworksCompanion({
    this.id = const Value.absent(),
    this.lessonId = const Value.absent(),
    this.title = const Value.absent(),
  });
  HomeworksCompanion.insert({
    this.id = const Value.absent(),
    required int lessonId,
    required String title,
  }) : lessonId = Value(lessonId),
       title = Value(title);
  static Insertable<Homework> custom({
    Expression<int>? id,
    Expression<int>? lessonId,
    Expression<String>? title,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lessonId != null) 'lesson_id': lessonId,
      if (title != null) 'title': title,
    });
  }

  HomeworksCompanion copyWith({
    Value<int>? id,
    Value<int>? lessonId,
    Value<String>? title,
  }) {
    return HomeworksCompanion(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      title: title ?? this.title,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lessonId.present) {
      map['lesson_id'] = Variable<int>(lessonId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HomeworksCompanion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }
}

class $GroupDaysTable extends GroupDays
    with TableInfo<$GroupDaysTable, GroupDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES class_table (id)',
    ),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinuteMeta = const VerificationMeta(
    'startMinute',
  );
  @override
  late final GeneratedColumn<int> startMinute = GeneratedColumn<int>(
    'start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [groupId, weekday, startMinute];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'group_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<GroupDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('start_minute')) {
      context.handle(
        _startMinuteMeta,
        startMinute.isAcceptableOrUnknown(
          data['start_minute']!,
          _startMinuteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinuteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {groupId, weekday};
  @override
  GroupDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GroupDay(
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      startMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute'],
      )!,
    );
  }

  @override
  $GroupDaysTable createAlias(String alias) {
    return $GroupDaysTable(attachedDatabase, alias);
  }
}

class GroupDay extends DataClass implements Insertable<GroupDay> {
  final int groupId;
  final int weekday;
  final int startMinute;
  const GroupDay({
    required this.groupId,
    required this.weekday,
    required this.startMinute,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['group_id'] = Variable<int>(groupId);
    map['weekday'] = Variable<int>(weekday);
    map['start_minute'] = Variable<int>(startMinute);
    return map;
  }

  GroupDaysCompanion toCompanion(bool nullToAbsent) {
    return GroupDaysCompanion(
      groupId: Value(groupId),
      weekday: Value(weekday),
      startMinute: Value(startMinute),
    );
  }

  factory GroupDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GroupDay(
      groupId: serializer.fromJson<int>(json['groupId']),
      weekday: serializer.fromJson<int>(json['weekday']),
      startMinute: serializer.fromJson<int>(json['startMinute']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'groupId': serializer.toJson<int>(groupId),
      'weekday': serializer.toJson<int>(weekday),
      'startMinute': serializer.toJson<int>(startMinute),
    };
  }

  GroupDay copyWith({int? groupId, int? weekday, int? startMinute}) => GroupDay(
    groupId: groupId ?? this.groupId,
    weekday: weekday ?? this.weekday,
    startMinute: startMinute ?? this.startMinute,
  );
  GroupDay copyWithCompanion(GroupDaysCompanion data) {
    return GroupDay(
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      startMinute: data.startMinute.present
          ? data.startMinute.value
          : this.startMinute,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GroupDay(')
          ..write('groupId: $groupId, ')
          ..write('weekday: $weekday, ')
          ..write('startMinute: $startMinute')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(groupId, weekday, startMinute);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GroupDay &&
          other.groupId == this.groupId &&
          other.weekday == this.weekday &&
          other.startMinute == this.startMinute);
}

class GroupDaysCompanion extends UpdateCompanion<GroupDay> {
  final Value<int> groupId;
  final Value<int> weekday;
  final Value<int> startMinute;
  final Value<int> rowid;
  const GroupDaysCompanion({
    this.groupId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GroupDaysCompanion.insert({
    required int groupId,
    required int weekday,
    required int startMinute,
    this.rowid = const Value.absent(),
  }) : groupId = Value(groupId),
       weekday = Value(weekday),
       startMinute = Value(startMinute);
  static Insertable<GroupDay> custom({
    Expression<int>? groupId,
    Expression<int>? weekday,
    Expression<int>? startMinute,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (groupId != null) 'group_id': groupId,
      if (weekday != null) 'weekday': weekday,
      if (startMinute != null) 'start_minute': startMinute,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GroupDaysCompanion copyWith({
    Value<int>? groupId,
    Value<int>? weekday,
    Value<int>? startMinute,
    Value<int>? rowid,
  }) {
    return GroupDaysCompanion(
      groupId: groupId ?? this.groupId,
      weekday: weekday ?? this.weekday,
      startMinute: startMinute ?? this.startMinute,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (startMinute.present) {
      map['start_minute'] = Variable<int>(startMinute.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupDaysCompanion(')
          ..write('groupId: $groupId, ')
          ..write('weekday: $weekday, ')
          ..write('startMinute: $startMinute, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExamTableTable extends ExamTable
    with TableInfo<$ExamTableTable, ExamTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<int> lessonId = GeneratedColumn<int>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lessons_table (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxScoreMeta = const VerificationMeta(
    'maxScore',
  );
  @override
  late final GeneratedColumn<double> maxScore = GeneratedColumn<double>(
    'max_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, lessonId, title, maxScore];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('max_score')) {
      context.handle(
        _maxScoreMeta,
        maxScore.isAcceptableOrUnknown(data['max_score']!, _maxScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_maxScoreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lesson_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      maxScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_score'],
      )!,
    );
  }

  @override
  $ExamTableTable createAlias(String alias) {
    return $ExamTableTable(attachedDatabase, alias);
  }
}

class ExamTableData extends DataClass implements Insertable<ExamTableData> {
  final int id;
  final int lessonId;
  final String title;
  final double maxScore;
  const ExamTableData({
    required this.id,
    required this.lessonId,
    required this.title,
    required this.maxScore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lesson_id'] = Variable<int>(lessonId);
    map['title'] = Variable<String>(title);
    map['max_score'] = Variable<double>(maxScore);
    return map;
  }

  ExamTableCompanion toCompanion(bool nullToAbsent) {
    return ExamTableCompanion(
      id: Value(id),
      lessonId: Value(lessonId),
      title: Value(title),
      maxScore: Value(maxScore),
    );
  }

  factory ExamTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamTableData(
      id: serializer.fromJson<int>(json['id']),
      lessonId: serializer.fromJson<int>(json['lessonId']),
      title: serializer.fromJson<String>(json['title']),
      maxScore: serializer.fromJson<double>(json['maxScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lessonId': serializer.toJson<int>(lessonId),
      'title': serializer.toJson<String>(title),
      'maxScore': serializer.toJson<double>(maxScore),
    };
  }

  ExamTableData copyWith({
    int? id,
    int? lessonId,
    String? title,
    double? maxScore,
  }) => ExamTableData(
    id: id ?? this.id,
    lessonId: lessonId ?? this.lessonId,
    title: title ?? this.title,
    maxScore: maxScore ?? this.maxScore,
  );
  ExamTableData copyWithCompanion(ExamTableCompanion data) {
    return ExamTableData(
      id: data.id.present ? data.id.value : this.id,
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      title: data.title.present ? data.title.value : this.title,
      maxScore: data.maxScore.present ? data.maxScore.value : this.maxScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamTableData(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('title: $title, ')
          ..write('maxScore: $maxScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lessonId, title, maxScore);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamTableData &&
          other.id == this.id &&
          other.lessonId == this.lessonId &&
          other.title == this.title &&
          other.maxScore == this.maxScore);
}

class ExamTableCompanion extends UpdateCompanion<ExamTableData> {
  final Value<int> id;
  final Value<int> lessonId;
  final Value<String> title;
  final Value<double> maxScore;
  const ExamTableCompanion({
    this.id = const Value.absent(),
    this.lessonId = const Value.absent(),
    this.title = const Value.absent(),
    this.maxScore = const Value.absent(),
  });
  ExamTableCompanion.insert({
    this.id = const Value.absent(),
    required int lessonId,
    required String title,
    required double maxScore,
  }) : lessonId = Value(lessonId),
       title = Value(title),
       maxScore = Value(maxScore);
  static Insertable<ExamTableData> custom({
    Expression<int>? id,
    Expression<int>? lessonId,
    Expression<String>? title,
    Expression<double>? maxScore,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lessonId != null) 'lesson_id': lessonId,
      if (title != null) 'title': title,
      if (maxScore != null) 'max_score': maxScore,
    });
  }

  ExamTableCompanion copyWith({
    Value<int>? id,
    Value<int>? lessonId,
    Value<String>? title,
    Value<double>? maxScore,
  }) {
    return ExamTableCompanion(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      title: title ?? this.title,
      maxScore: maxScore ?? this.maxScore,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lessonId.present) {
      map['lesson_id'] = Variable<int>(lessonId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (maxScore.present) {
      map['max_score'] = Variable<double>(maxScore.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamTableCompanion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('title: $title, ')
          ..write('maxScore: $maxScore')
          ..write(')'))
        .toString();
  }
}

class $LessonRecordsTable extends LessonRecords
    with TableInfo<$LessonRecordsTable, LessonRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<int> lessonId = GeneratedColumn<int>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lessons_table (id)',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student_table (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Attendance?, String> attendance =
      GeneratedColumn<String>(
        'attendance',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Attendance?>($LessonRecordsTable.$converterattendancen);
  @override
  late final GeneratedColumnWithTypeConverter<Attitude?, String> attitude =
      GeneratedColumn<String>(
        'attitude',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Attitude?>($LessonRecordsTable.$converterattituden);
  @override
  List<GeneratedColumn> get $columns => [
    lessonId,
    studentId,
    attendance,
    attitude,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lessonId, studentId};
  @override
  LessonRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonRecord(
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lesson_id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      attendance: $LessonRecordsTable.$converterattendancen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attendance'],
        ),
      ),
      attitude: $LessonRecordsTable.$converterattituden.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attitude'],
        ),
      ),
    );
  }

  @override
  $LessonRecordsTable createAlias(String alias) {
    return $LessonRecordsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Attendance, String, String> $converterattendance =
      const EnumNameConverter<Attendance>(Attendance.values);
  static JsonTypeConverter2<Attendance?, String?, String?>
  $converterattendancen = JsonTypeConverter2.asNullable($converterattendance);
  static JsonTypeConverter2<Attitude, String, String> $converterattitude =
      const EnumNameConverter<Attitude>(Attitude.values);
  static JsonTypeConverter2<Attitude?, String?, String?> $converterattituden =
      JsonTypeConverter2.asNullable($converterattitude);
}

class LessonRecord extends DataClass implements Insertable<LessonRecord> {
  final int lessonId;
  final int studentId;
  final Attendance? attendance;
  final Attitude? attitude;
  const LessonRecord({
    required this.lessonId,
    required this.studentId,
    this.attendance,
    this.attitude,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lesson_id'] = Variable<int>(lessonId);
    map['student_id'] = Variable<int>(studentId);
    if (!nullToAbsent || attendance != null) {
      map['attendance'] = Variable<String>(
        $LessonRecordsTable.$converterattendancen.toSql(attendance),
      );
    }
    if (!nullToAbsent || attitude != null) {
      map['attitude'] = Variable<String>(
        $LessonRecordsTable.$converterattituden.toSql(attitude),
      );
    }
    return map;
  }

  LessonRecordsCompanion toCompanion(bool nullToAbsent) {
    return LessonRecordsCompanion(
      lessonId: Value(lessonId),
      studentId: Value(studentId),
      attendance: attendance == null && nullToAbsent
          ? const Value.absent()
          : Value(attendance),
      attitude: attitude == null && nullToAbsent
          ? const Value.absent()
          : Value(attitude),
    );
  }

  factory LessonRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonRecord(
      lessonId: serializer.fromJson<int>(json['lessonId']),
      studentId: serializer.fromJson<int>(json['studentId']),
      attendance: $LessonRecordsTable.$converterattendancen.fromJson(
        serializer.fromJson<String?>(json['attendance']),
      ),
      attitude: $LessonRecordsTable.$converterattituden.fromJson(
        serializer.fromJson<String?>(json['attitude']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lessonId': serializer.toJson<int>(lessonId),
      'studentId': serializer.toJson<int>(studentId),
      'attendance': serializer.toJson<String?>(
        $LessonRecordsTable.$converterattendancen.toJson(attendance),
      ),
      'attitude': serializer.toJson<String?>(
        $LessonRecordsTable.$converterattituden.toJson(attitude),
      ),
    };
  }

  LessonRecord copyWith({
    int? lessonId,
    int? studentId,
    Value<Attendance?> attendance = const Value.absent(),
    Value<Attitude?> attitude = const Value.absent(),
  }) => LessonRecord(
    lessonId: lessonId ?? this.lessonId,
    studentId: studentId ?? this.studentId,
    attendance: attendance.present ? attendance.value : this.attendance,
    attitude: attitude.present ? attitude.value : this.attitude,
  );
  LessonRecord copyWithCompanion(LessonRecordsCompanion data) {
    return LessonRecord(
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      attendance: data.attendance.present
          ? data.attendance.value
          : this.attendance,
      attitude: data.attitude.present ? data.attitude.value : this.attitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonRecord(')
          ..write('lessonId: $lessonId, ')
          ..write('studentId: $studentId, ')
          ..write('attendance: $attendance, ')
          ..write('attitude: $attitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lessonId, studentId, attendance, attitude);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonRecord &&
          other.lessonId == this.lessonId &&
          other.studentId == this.studentId &&
          other.attendance == this.attendance &&
          other.attitude == this.attitude);
}

class LessonRecordsCompanion extends UpdateCompanion<LessonRecord> {
  final Value<int> lessonId;
  final Value<int> studentId;
  final Value<Attendance?> attendance;
  final Value<Attitude?> attitude;
  final Value<int> rowid;
  const LessonRecordsCompanion({
    this.lessonId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.attendance = const Value.absent(),
    this.attitude = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonRecordsCompanion.insert({
    required int lessonId,
    required int studentId,
    this.attendance = const Value.absent(),
    this.attitude = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : lessonId = Value(lessonId),
       studentId = Value(studentId);
  static Insertable<LessonRecord> custom({
    Expression<int>? lessonId,
    Expression<int>? studentId,
    Expression<String>? attendance,
    Expression<String>? attitude,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lessonId != null) 'lesson_id': lessonId,
      if (studentId != null) 'student_id': studentId,
      if (attendance != null) 'attendance': attendance,
      if (attitude != null) 'attitude': attitude,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonRecordsCompanion copyWith({
    Value<int>? lessonId,
    Value<int>? studentId,
    Value<Attendance?>? attendance,
    Value<Attitude?>? attitude,
    Value<int>? rowid,
  }) {
    return LessonRecordsCompanion(
      lessonId: lessonId ?? this.lessonId,
      studentId: studentId ?? this.studentId,
      attendance: attendance ?? this.attendance,
      attitude: attitude ?? this.attitude,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lessonId.present) {
      map['lesson_id'] = Variable<int>(lessonId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (attendance.present) {
      map['attendance'] = Variable<String>(
        $LessonRecordsTable.$converterattendancen.toSql(attendance.value),
      );
    }
    if (attitude.present) {
      map['attitude'] = Variable<String>(
        $LessonRecordsTable.$converterattituden.toSql(attitude.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonRecordsCompanion(')
          ..write('lessonId: $lessonId, ')
          ..write('studentId: $studentId, ')
          ..write('attendance: $attendance, ')
          ..write('attitude: $attitude, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HomeworkResultsTable extends HomeworkResults
    with TableInfo<$HomeworkResultsTable, HomeworkResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HomeworkResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _homeworkIdMeta = const VerificationMeta(
    'homeworkId',
  );
  @override
  late final GeneratedColumn<int> homeworkId = GeneratedColumn<int>(
    'homework_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES homeworks (id)',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student_table (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<HomeworkStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<HomeworkStatus>($HomeworkResultsTable.$converterstatus);
  @override
  List<GeneratedColumn> get $columns => [homeworkId, studentId, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'homework_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<HomeworkResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('homework_id')) {
      context.handle(
        _homeworkIdMeta,
        homeworkId.isAcceptableOrUnknown(data['homework_id']!, _homeworkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_homeworkIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {homeworkId, studentId};
  @override
  HomeworkResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HomeworkResult(
      homeworkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}homework_id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      status: $HomeworkResultsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
    );
  }

  @override
  $HomeworkResultsTable createAlias(String alias) {
    return $HomeworkResultsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HomeworkStatus, String, String> $converterstatus =
      const EnumNameConverter<HomeworkStatus>(HomeworkStatus.values);
}

class HomeworkResult extends DataClass implements Insertable<HomeworkResult> {
  final int homeworkId;
  final int studentId;
  final HomeworkStatus status;
  const HomeworkResult({
    required this.homeworkId,
    required this.studentId,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['homework_id'] = Variable<int>(homeworkId);
    map['student_id'] = Variable<int>(studentId);
    {
      map['status'] = Variable<String>(
        $HomeworkResultsTable.$converterstatus.toSql(status),
      );
    }
    return map;
  }

  HomeworkResultsCompanion toCompanion(bool nullToAbsent) {
    return HomeworkResultsCompanion(
      homeworkId: Value(homeworkId),
      studentId: Value(studentId),
      status: Value(status),
    );
  }

  factory HomeworkResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HomeworkResult(
      homeworkId: serializer.fromJson<int>(json['homeworkId']),
      studentId: serializer.fromJson<int>(json['studentId']),
      status: $HomeworkResultsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'homeworkId': serializer.toJson<int>(homeworkId),
      'studentId': serializer.toJson<int>(studentId),
      'status': serializer.toJson<String>(
        $HomeworkResultsTable.$converterstatus.toJson(status),
      ),
    };
  }

  HomeworkResult copyWith({
    int? homeworkId,
    int? studentId,
    HomeworkStatus? status,
  }) => HomeworkResult(
    homeworkId: homeworkId ?? this.homeworkId,
    studentId: studentId ?? this.studentId,
    status: status ?? this.status,
  );
  HomeworkResult copyWithCompanion(HomeworkResultsCompanion data) {
    return HomeworkResult(
      homeworkId: data.homeworkId.present
          ? data.homeworkId.value
          : this.homeworkId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HomeworkResult(')
          ..write('homeworkId: $homeworkId, ')
          ..write('studentId: $studentId, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(homeworkId, studentId, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HomeworkResult &&
          other.homeworkId == this.homeworkId &&
          other.studentId == this.studentId &&
          other.status == this.status);
}

class HomeworkResultsCompanion extends UpdateCompanion<HomeworkResult> {
  final Value<int> homeworkId;
  final Value<int> studentId;
  final Value<HomeworkStatus> status;
  final Value<int> rowid;
  const HomeworkResultsCompanion({
    this.homeworkId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HomeworkResultsCompanion.insert({
    required int homeworkId,
    required int studentId,
    required HomeworkStatus status,
    this.rowid = const Value.absent(),
  }) : homeworkId = Value(homeworkId),
       studentId = Value(studentId),
       status = Value(status);
  static Insertable<HomeworkResult> custom({
    Expression<int>? homeworkId,
    Expression<int>? studentId,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (homeworkId != null) 'homework_id': homeworkId,
      if (studentId != null) 'student_id': studentId,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HomeworkResultsCompanion copyWith({
    Value<int>? homeworkId,
    Value<int>? studentId,
    Value<HomeworkStatus>? status,
    Value<int>? rowid,
  }) {
    return HomeworkResultsCompanion(
      homeworkId: homeworkId ?? this.homeworkId,
      studentId: studentId ?? this.studentId,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (homeworkId.present) {
      map['homework_id'] = Variable<int>(homeworkId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $HomeworkResultsTable.$converterstatus.toSql(status.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HomeworkResultsCompanion(')
          ..write('homeworkId: $homeworkId, ')
          ..write('studentId: $studentId, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExamScoresTable extends ExamScores
    with TableInfo<$ExamScoresTable, ExamScore> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamScoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _examIdMeta = const VerificationMeta('examId');
  @override
  late final GeneratedColumn<int> examId = GeneratedColumn<int>(
    'exam_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exam_table (id)',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exam_table (id)',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [examId, studentId, score];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_scores';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamScore> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exam_id')) {
      context.handle(
        _examIdMeta,
        examId.isAcceptableOrUnknown(data['exam_id']!, _examIdMeta),
      );
    } else if (isInserting) {
      context.missing(_examIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {examId, studentId};
  @override
  ExamScore map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamScore(
      examId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exam_id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      )!,
    );
  }

  @override
  $ExamScoresTable createAlias(String alias) {
    return $ExamScoresTable(attachedDatabase, alias);
  }
}

class ExamScore extends DataClass implements Insertable<ExamScore> {
  final int examId;
  final int studentId;
  final double score;
  const ExamScore({
    required this.examId,
    required this.studentId,
    required this.score,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exam_id'] = Variable<int>(examId);
    map['student_id'] = Variable<int>(studentId);
    map['score'] = Variable<double>(score);
    return map;
  }

  ExamScoresCompanion toCompanion(bool nullToAbsent) {
    return ExamScoresCompanion(
      examId: Value(examId),
      studentId: Value(studentId),
      score: Value(score),
    );
  }

  factory ExamScore.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamScore(
      examId: serializer.fromJson<int>(json['examId']),
      studentId: serializer.fromJson<int>(json['studentId']),
      score: serializer.fromJson<double>(json['score']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'examId': serializer.toJson<int>(examId),
      'studentId': serializer.toJson<int>(studentId),
      'score': serializer.toJson<double>(score),
    };
  }

  ExamScore copyWith({int? examId, int? studentId, double? score}) => ExamScore(
    examId: examId ?? this.examId,
    studentId: studentId ?? this.studentId,
    score: score ?? this.score,
  );
  ExamScore copyWithCompanion(ExamScoresCompanion data) {
    return ExamScore(
      examId: data.examId.present ? data.examId.value : this.examId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      score: data.score.present ? data.score.value : this.score,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamScore(')
          ..write('examId: $examId, ')
          ..write('studentId: $studentId, ')
          ..write('score: $score')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(examId, studentId, score);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamScore &&
          other.examId == this.examId &&
          other.studentId == this.studentId &&
          other.score == this.score);
}

class ExamScoresCompanion extends UpdateCompanion<ExamScore> {
  final Value<int> examId;
  final Value<int> studentId;
  final Value<double> score;
  final Value<int> rowid;
  const ExamScoresCompanion({
    this.examId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.score = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamScoresCompanion.insert({
    required int examId,
    required int studentId,
    required double score,
    this.rowid = const Value.absent(),
  }) : examId = Value(examId),
       studentId = Value(studentId),
       score = Value(score);
  static Insertable<ExamScore> custom({
    Expression<int>? examId,
    Expression<int>? studentId,
    Expression<double>? score,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (examId != null) 'exam_id': examId,
      if (studentId != null) 'student_id': studentId,
      if (score != null) 'score': score,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamScoresCompanion copyWith({
    Value<int>? examId,
    Value<int>? studentId,
    Value<double>? score,
    Value<int>? rowid,
  }) {
    return ExamScoresCompanion(
      examId: examId ?? this.examId,
      studentId: studentId ?? this.studentId,
      score: score ?? this.score,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (examId.present) {
      map['exam_id'] = Variable<int>(examId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamScoresCompanion(')
          ..write('examId: $examId, ')
          ..write('studentId: $studentId, ')
          ..write('score: $score, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClassTableTable classTable = $ClassTableTable(this);
  late final $StudentTableTable studentTable = $StudentTableTable(this);
  late final $LessonsTableTable lessonsTable = $LessonsTableTable(this);
  late final $HomeworksTable homeworks = $HomeworksTable(this);
  late final $GroupDaysTable groupDays = $GroupDaysTable(this);
  late final $ExamTableTable examTable = $ExamTableTable(this);
  late final $LessonRecordsTable lessonRecords = $LessonRecordsTable(this);
  late final $HomeworkResultsTable homeworkResults = $HomeworkResultsTable(
    this,
  );
  late final $ExamScoresTable examScores = $ExamScoresTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    classTable,
    studentTable,
    lessonsTable,
    homeworks,
    groupDays,
    examTable,
    lessonRecords,
    homeworkResults,
    examScores,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'class_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('student_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'class_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lessons_table', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ClassTableTableCreateCompanionBuilder =
    ClassTableCompanion Function({
      Value<int> id,
      required String name,
      required int salaryPerStudent,
      required String whatsAppGroup,
    });
typedef $$ClassTableTableUpdateCompanionBuilder =
    ClassTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> salaryPerStudent,
      Value<String> whatsAppGroup,
    });

final class $$ClassTableTableReferences
    extends BaseReferences<_$AppDatabase, $ClassTableTable, ClassTableData> {
  $$ClassTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StudentTableTable, List<StudentTableData>>
  _studentTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentTable,
    aliasName: 'class_table__id__student_table__class_id',
  );

  $$StudentTableTableProcessedTableManager get studentTableRefs {
    final manager = $$StudentTableTableTableManager(
      $_db,
      $_db.studentTable,
    ).filter((f) => f.classId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LessonsTableTable, List<LessonsTableData>>
  _lessonsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lessonsTable,
    aliasName: 'class_table__id__lessons_table__class_id',
  );

  $$LessonsTableTableProcessedTableManager get lessonsTableRefs {
    final manager = $$LessonsTableTableTableManager(
      $_db,
      $_db.lessonsTable,
    ).filter((f) => f.classId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GroupDaysTable, List<GroupDay>>
  _groupDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.groupDays,
    aliasName: 'class_table__id__group_days__group_id',
  );

  $$GroupDaysTableProcessedTableManager get groupDaysRefs {
    final manager = $$GroupDaysTableTableManager(
      $_db,
      $_db.groupDays,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_groupDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClassTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClassTableTable> {
  $$ClassTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salaryPerStudent => $composableBuilder(
    column: $table.salaryPerStudent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whatsAppGroup => $composableBuilder(
    column: $table.whatsAppGroup,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> studentTableRefs(
    Expression<bool> Function($$StudentTableTableFilterComposer f) f,
  ) {
    final $$StudentTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.classId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableFilterComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lessonsTableRefs(
    Expression<bool> Function($$LessonsTableTableFilterComposer f) f,
  ) {
    final $$LessonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.classId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableFilterComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> groupDaysRefs(
    Expression<bool> Function($$GroupDaysTableFilterComposer f) f,
  ) {
    final $$GroupDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupDays,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupDaysTableFilterComposer(
            $db: $db,
            $table: $db.groupDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClassTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassTableTable> {
  $$ClassTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salaryPerStudent => $composableBuilder(
    column: $table.salaryPerStudent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whatsAppGroup => $composableBuilder(
    column: $table.whatsAppGroup,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClassTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassTableTable> {
  $$ClassTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get salaryPerStudent => $composableBuilder(
    column: $table.salaryPerStudent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get whatsAppGroup => $composableBuilder(
    column: $table.whatsAppGroup,
    builder: (column) => column,
  );

  Expression<T> studentTableRefs<T extends Object>(
    Expression<T> Function($$StudentTableTableAnnotationComposer a) f,
  ) {
    final $$StudentTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.classId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lessonsTableRefs<T extends Object>(
    Expression<T> Function($$LessonsTableTableAnnotationComposer a) f,
  ) {
    final $$LessonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.classId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> groupDaysRefs<T extends Object>(
    Expression<T> Function($$GroupDaysTableAnnotationComposer a) f,
  ) {
    final $$GroupDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupDays,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.groupDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClassTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassTableTable,
          ClassTableData,
          $$ClassTableTableFilterComposer,
          $$ClassTableTableOrderingComposer,
          $$ClassTableTableAnnotationComposer,
          $$ClassTableTableCreateCompanionBuilder,
          $$ClassTableTableUpdateCompanionBuilder,
          (ClassTableData, $$ClassTableTableReferences),
          ClassTableData,
          PrefetchHooks Function({
            bool studentTableRefs,
            bool lessonsTableRefs,
            bool groupDaysRefs,
          })
        > {
  $$ClassTableTableTableManager(_$AppDatabase db, $ClassTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> salaryPerStudent = const Value.absent(),
                Value<String> whatsAppGroup = const Value.absent(),
              }) => ClassTableCompanion(
                id: id,
                name: name,
                salaryPerStudent: salaryPerStudent,
                whatsAppGroup: whatsAppGroup,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int salaryPerStudent,
                required String whatsAppGroup,
              }) => ClassTableCompanion.insert(
                id: id,
                name: name,
                salaryPerStudent: salaryPerStudent,
                whatsAppGroup: whatsAppGroup,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClassTableTable, ClassTableData>(table),
                  $$ClassTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentTableRefs = false,
                lessonsTableRefs = false,
                groupDaysRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentTableRefs) db.studentTable,
                    if (lessonsTableRefs) db.lessonsTable,
                    if (groupDaysRefs) db.groupDays,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentTableRefs)
                        await $_getPrefetchedData<
                          ClassTableData,
                          $ClassTableTable,
                          StudentTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClassTableTableReferences
                              ._studentTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassTableTableReferences(
                                db,
                                table,
                                p0,
                              ).studentTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.classId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (lessonsTableRefs)
                        await $_getPrefetchedData<
                          ClassTableData,
                          $ClassTableTable,
                          LessonsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClassTableTableReferences
                              ._lessonsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassTableTableReferences(
                                db,
                                table,
                                p0,
                              ).lessonsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.classId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (groupDaysRefs)
                        await $_getPrefetchedData<
                          ClassTableData,
                          $ClassTableTable,
                          GroupDay
                        >(
                          currentTable: table,
                          referencedTable: $$ClassTableTableReferences
                              ._groupDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassTableTableReferences(
                                db,
                                table,
                                p0,
                              ).groupDaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClassTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassTableTable,
      ClassTableData,
      $$ClassTableTableFilterComposer,
      $$ClassTableTableOrderingComposer,
      $$ClassTableTableAnnotationComposer,
      $$ClassTableTableCreateCompanionBuilder,
      $$ClassTableTableUpdateCompanionBuilder,
      (ClassTableData, $$ClassTableTableReferences),
      ClassTableData,
      PrefetchHooks Function({
        bool studentTableRefs,
        bool lessonsTableRefs,
        bool groupDaysRefs,
      })
    >;
typedef $$StudentTableTableCreateCompanionBuilder =
    StudentTableCompanion Function({
      Value<int> id,
      required String name,
      required String phoneNumber,
      required String parentName,
      required String gender,
      required String parentPhoneNumber,
      Value<int?> classId,
    });
typedef $$StudentTableTableUpdateCompanionBuilder =
    StudentTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> phoneNumber,
      Value<String> parentName,
      Value<String> gender,
      Value<String> parentPhoneNumber,
      Value<int?> classId,
    });

final class $$StudentTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $StudentTableTable, StudentTableData> {
  $$StudentTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClassTableTable _classIdTable(_$AppDatabase db) =>
      db.classTable.createAlias('student_table__class_id__class_table__id');

  $$ClassTableTableProcessedTableManager? get classId {
    final $_column = $_itemColumn<int>('class_id');
    if ($_column == null) return null;
    final manager = $$ClassTableTableTableManager(
      $_db,
      $_db.classTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_classIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LessonRecordsTable, List<LessonRecord>>
  _lessonRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lessonRecords,
    aliasName: 'student_table__id__lesson_records__student_id',
  );

  $$LessonRecordsTableProcessedTableManager get lessonRecordsRefs {
    final manager = $$LessonRecordsTableTableManager(
      $_db,
      $_db.lessonRecords,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HomeworkResultsTable, List<HomeworkResult>>
  _homeworkResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.homeworkResults,
    aliasName: 'student_table__id__homework_results__student_id',
  );

  $$HomeworkResultsTableProcessedTableManager get homeworkResultsRefs {
    final manager = $$HomeworkResultsTableTableManager(
      $_db,
      $_db.homeworkResults,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _homeworkResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentTableTable> {
  $$StudentTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentPhoneNumber => $composableBuilder(
    column: $table.parentPhoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassTableTableFilterComposer get classId {
    final $$ClassTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableFilterComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> lessonRecordsRefs(
    Expression<bool> Function($$LessonRecordsTableFilterComposer f) f,
  ) {
    final $$LessonRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonRecords,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonRecordsTableFilterComposer(
            $db: $db,
            $table: $db.lessonRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> homeworkResultsRefs(
    Expression<bool> Function($$HomeworkResultsTableFilterComposer f) f,
  ) {
    final $$HomeworkResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworkResults,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworkResultsTableFilterComposer(
            $db: $db,
            $table: $db.homeworkResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentTableTable> {
  $$StudentTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentPhoneNumber => $composableBuilder(
    column: $table.parentPhoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassTableTableOrderingComposer get classId {
    final $$ClassTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableOrderingComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentTableTable> {
  $$StudentTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get parentPhoneNumber => $composableBuilder(
    column: $table.parentPhoneNumber,
    builder: (column) => column,
  );

  $$ClassTableTableAnnotationComposer get classId {
    final $$ClassTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableAnnotationComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> lessonRecordsRefs<T extends Object>(
    Expression<T> Function($$LessonRecordsTableAnnotationComposer a) f,
  ) {
    final $$LessonRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonRecords,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> homeworkResultsRefs<T extends Object>(
    Expression<T> Function($$HomeworkResultsTableAnnotationComposer a) f,
  ) {
    final $$HomeworkResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworkResults,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworkResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeworkResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentTableTable,
          StudentTableData,
          $$StudentTableTableFilterComposer,
          $$StudentTableTableOrderingComposer,
          $$StudentTableTableAnnotationComposer,
          $$StudentTableTableCreateCompanionBuilder,
          $$StudentTableTableUpdateCompanionBuilder,
          (StudentTableData, $$StudentTableTableReferences),
          StudentTableData,
          PrefetchHooks Function({
            bool classId,
            bool lessonRecordsRefs,
            bool homeworkResultsRefs,
          })
        > {
  $$StudentTableTableTableManager(_$AppDatabase db, $StudentTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String> parentName = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> parentPhoneNumber = const Value.absent(),
                Value<int?> classId = const Value.absent(),
              }) => StudentTableCompanion(
                id: id,
                name: name,
                phoneNumber: phoneNumber,
                parentName: parentName,
                gender: gender,
                parentPhoneNumber: parentPhoneNumber,
                classId: classId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String phoneNumber,
                required String parentName,
                required String gender,
                required String parentPhoneNumber,
                Value<int?> classId = const Value.absent(),
              }) => StudentTableCompanion.insert(
                id: id,
                name: name,
                phoneNumber: phoneNumber,
                parentName: parentName,
                gender: gender,
                parentPhoneNumber: parentPhoneNumber,
                classId: classId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudentTableTable, StudentTableData>(table),
                  $$StudentTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                classId = false,
                lessonRecordsRefs = false,
                homeworkResultsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lessonRecordsRefs) db.lessonRecords,
                    if (homeworkResultsRefs) db.homeworkResults,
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
                        if (classId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.classId,
                                    referencedTable:
                                        $$StudentTableTableReferences
                                            ._classIdTable(db),
                                    referencedColumn:
                                        $$StudentTableTableReferences
                                            ._classIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lessonRecordsRefs)
                        await $_getPrefetchedData<
                          StudentTableData,
                          $StudentTableTable,
                          LessonRecord
                        >(
                          currentTable: table,
                          referencedTable: $$StudentTableTableReferences
                              ._lessonRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentTableTableReferences(
                                db,
                                table,
                                p0,
                              ).lessonRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (homeworkResultsRefs)
                        await $_getPrefetchedData<
                          StudentTableData,
                          $StudentTableTable,
                          HomeworkResult
                        >(
                          currentTable: table,
                          referencedTable: $$StudentTableTableReferences
                              ._homeworkResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentTableTableReferences(
                                db,
                                table,
                                p0,
                              ).homeworkResultsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StudentTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentTableTable,
      StudentTableData,
      $$StudentTableTableFilterComposer,
      $$StudentTableTableOrderingComposer,
      $$StudentTableTableAnnotationComposer,
      $$StudentTableTableCreateCompanionBuilder,
      $$StudentTableTableUpdateCompanionBuilder,
      (StudentTableData, $$StudentTableTableReferences),
      StudentTableData,
      PrefetchHooks Function({
        bool classId,
        bool lessonRecordsRefs,
        bool homeworkResultsRefs,
      })
    >;
typedef $$LessonsTableTableCreateCompanionBuilder =
    LessonsTableCompanion Function({
      Value<int> id,
      required DateTime date,
      required int classId,
    });
typedef $$LessonsTableTableUpdateCompanionBuilder =
    LessonsTableCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<int> classId,
    });

final class $$LessonsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $LessonsTableTable, LessonsTableData> {
  $$LessonsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClassTableTable _classIdTable(_$AppDatabase db) =>
      db.classTable.createAlias('lessons_table__class_id__class_table__id');

  $$ClassTableTableProcessedTableManager get classId {
    final $_column = $_itemColumn<int>('class_id')!;

    final manager = $$ClassTableTableTableManager(
      $_db,
      $_db.classTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_classIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$HomeworksTable, List<Homework>>
  _homeworksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.homeworks,
    aliasName: 'lessons_table__id__homeworks__lesson_id',
  );

  $$HomeworksTableProcessedTableManager get homeworksRefs {
    final manager = $$HomeworksTableTableManager(
      $_db,
      $_db.homeworks,
    ).filter((f) => f.lessonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_homeworksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExamTableTable, List<ExamTableData>>
  _examTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examTable,
    aliasName: 'lessons_table__id__exam_table__lesson_id',
  );

  $$ExamTableTableProcessedTableManager get examTableRefs {
    final manager = $$ExamTableTableTableManager(
      $_db,
      $_db.examTable,
    ).filter((f) => f.lessonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_examTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LessonRecordsTable, List<LessonRecord>>
  _lessonRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lessonRecords,
    aliasName: 'lessons_table__id__lesson_records__lesson_id',
  );

  $$LessonRecordsTableProcessedTableManager get lessonRecordsRefs {
    final manager = $$LessonRecordsTableTableManager(
      $_db,
      $_db.lessonRecords,
    ).filter((f) => f.lessonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LessonsTableTableFilterComposer
    extends Composer<_$AppDatabase, $LessonsTableTable> {
  $$LessonsTableTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassTableTableFilterComposer get classId {
    final $$ClassTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableFilterComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> homeworksRefs(
    Expression<bool> Function($$HomeworksTableFilterComposer f) f,
  ) {
    final $$HomeworksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworks,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworksTableFilterComposer(
            $db: $db,
            $table: $db.homeworks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> examTableRefs(
    Expression<bool> Function($$ExamTableTableFilterComposer f) f,
  ) {
    final $$ExamTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableFilterComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lessonRecordsRefs(
    Expression<bool> Function($$LessonRecordsTableFilterComposer f) f,
  ) {
    final $$LessonRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonRecords,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonRecordsTableFilterComposer(
            $db: $db,
            $table: $db.lessonRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LessonsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonsTableTable> {
  $$LessonsTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassTableTableOrderingComposer get classId {
    final $$ClassTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableOrderingComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonsTableTable> {
  $$LessonsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  $$ClassTableTableAnnotationComposer get classId {
    final $$ClassTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableAnnotationComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> homeworksRefs<T extends Object>(
    Expression<T> Function($$HomeworksTableAnnotationComposer a) f,
  ) {
    final $$HomeworksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworks,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworksTableAnnotationComposer(
            $db: $db,
            $table: $db.homeworks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> examTableRefs<T extends Object>(
    Expression<T> Function($$ExamTableTableAnnotationComposer a) f,
  ) {
    final $$ExamTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableAnnotationComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lessonRecordsRefs<T extends Object>(
    Expression<T> Function($$LessonRecordsTableAnnotationComposer a) f,
  ) {
    final $$LessonRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonRecords,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LessonsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonsTableTable,
          LessonsTableData,
          $$LessonsTableTableFilterComposer,
          $$LessonsTableTableOrderingComposer,
          $$LessonsTableTableAnnotationComposer,
          $$LessonsTableTableCreateCompanionBuilder,
          $$LessonsTableTableUpdateCompanionBuilder,
          (LessonsTableData, $$LessonsTableTableReferences),
          LessonsTableData,
          PrefetchHooks Function({
            bool classId,
            bool homeworksRefs,
            bool examTableRefs,
            bool lessonRecordsRefs,
          })
        > {
  $$LessonsTableTableTableManager(_$AppDatabase db, $LessonsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> classId = const Value.absent(),
              }) => LessonsTableCompanion(id: id, date: date, classId: classId),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required int classId,
              }) => LessonsTableCompanion.insert(
                id: id,
                date: date,
                classId: classId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonsTableTable, LessonsTableData>(table),
                  $$LessonsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                classId = false,
                homeworksRefs = false,
                examTableRefs = false,
                lessonRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (homeworksRefs) db.homeworks,
                    if (examTableRefs) db.examTable,
                    if (lessonRecordsRefs) db.lessonRecords,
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
                        if (classId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.classId,
                                    referencedTable:
                                        $$LessonsTableTableReferences
                                            ._classIdTable(db),
                                    referencedColumn:
                                        $$LessonsTableTableReferences
                                            ._classIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (homeworksRefs)
                        await $_getPrefetchedData<
                          LessonsTableData,
                          $LessonsTableTable,
                          Homework
                        >(
                          currentTable: table,
                          referencedTable: $$LessonsTableTableReferences
                              ._homeworksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LessonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).homeworksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lessonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (examTableRefs)
                        await $_getPrefetchedData<
                          LessonsTableData,
                          $LessonsTableTable,
                          ExamTableData
                        >(
                          currentTable: table,
                          referencedTable: $$LessonsTableTableReferences
                              ._examTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LessonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).examTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lessonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (lessonRecordsRefs)
                        await $_getPrefetchedData<
                          LessonsTableData,
                          $LessonsTableTable,
                          LessonRecord
                        >(
                          currentTable: table,
                          referencedTable: $$LessonsTableTableReferences
                              ._lessonRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LessonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).lessonRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lessonId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LessonsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonsTableTable,
      LessonsTableData,
      $$LessonsTableTableFilterComposer,
      $$LessonsTableTableOrderingComposer,
      $$LessonsTableTableAnnotationComposer,
      $$LessonsTableTableCreateCompanionBuilder,
      $$LessonsTableTableUpdateCompanionBuilder,
      (LessonsTableData, $$LessonsTableTableReferences),
      LessonsTableData,
      PrefetchHooks Function({
        bool classId,
        bool homeworksRefs,
        bool examTableRefs,
        bool lessonRecordsRefs,
      })
    >;
typedef $$HomeworksTableCreateCompanionBuilder =
    HomeworksCompanion Function({
      Value<int> id,
      required int lessonId,
      required String title,
    });
typedef $$HomeworksTableUpdateCompanionBuilder =
    HomeworksCompanion Function({
      Value<int> id,
      Value<int> lessonId,
      Value<String> title,
    });

final class $$HomeworksTableReferences
    extends BaseReferences<_$AppDatabase, $HomeworksTable, Homework> {
  $$HomeworksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LessonsTableTable _lessonIdTable(_$AppDatabase db) =>
      db.lessonsTable.createAlias('homeworks__lesson_id__lessons_table__id');

  $$LessonsTableTableProcessedTableManager get lessonId {
    final $_column = $_itemColumn<int>('lesson_id')!;

    final manager = $$LessonsTableTableTableManager(
      $_db,
      $_db.lessonsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$HomeworkResultsTable, List<HomeworkResult>>
  _homeworkResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.homeworkResults,
    aliasName: 'homeworks__id__homework_results__homework_id',
  );

  $$HomeworkResultsTableProcessedTableManager get homeworkResultsRefs {
    final manager = $$HomeworkResultsTableTableManager(
      $_db,
      $_db.homeworkResults,
    ).filter((f) => f.homeworkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _homeworkResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HomeworksTableFilterComposer
    extends Composer<_$AppDatabase, $HomeworksTable> {
  $$HomeworksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  $$LessonsTableTableFilterComposer get lessonId {
    final $$LessonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableFilterComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> homeworkResultsRefs(
    Expression<bool> Function($$HomeworkResultsTableFilterComposer f) f,
  ) {
    final $$HomeworkResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworkResults,
      getReferencedColumn: (t) => t.homeworkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworkResultsTableFilterComposer(
            $db: $db,
            $table: $db.homeworkResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HomeworksTableOrderingComposer
    extends Composer<_$AppDatabase, $HomeworksTable> {
  $$HomeworksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  $$LessonsTableTableOrderingComposer get lessonId {
    final $$LessonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeworksTableAnnotationComposer
    extends Composer<_$AppDatabase, $HomeworksTable> {
  $$HomeworksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  $$LessonsTableTableAnnotationComposer get lessonId {
    final $$LessonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> homeworkResultsRefs<T extends Object>(
    Expression<T> Function($$HomeworkResultsTableAnnotationComposer a) f,
  ) {
    final $$HomeworkResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeworkResults,
      getReferencedColumn: (t) => t.homeworkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworkResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeworkResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HomeworksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HomeworksTable,
          Homework,
          $$HomeworksTableFilterComposer,
          $$HomeworksTableOrderingComposer,
          $$HomeworksTableAnnotationComposer,
          $$HomeworksTableCreateCompanionBuilder,
          $$HomeworksTableUpdateCompanionBuilder,
          (Homework, $$HomeworksTableReferences),
          Homework,
          PrefetchHooks Function({bool lessonId, bool homeworkResultsRefs})
        > {
  $$HomeworksTableTableManager(_$AppDatabase db, $HomeworksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HomeworksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HomeworksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HomeworksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lessonId = const Value.absent(),
                Value<String> title = const Value.absent(),
              }) =>
                  HomeworksCompanion(id: id, lessonId: lessonId, title: title),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int lessonId,
                required String title,
              }) => HomeworksCompanion.insert(
                id: id,
                lessonId: lessonId,
                title: title,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HomeworksTable, Homework>(table),
                  $$HomeworksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({lessonId = false, homeworkResultsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (homeworkResultsRefs) db.homeworkResults,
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
                        if (lessonId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lessonId,
                                    referencedTable: $$HomeworksTableReferences
                                        ._lessonIdTable(db),
                                    referencedColumn: $$HomeworksTableReferences
                                        ._lessonIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (homeworkResultsRefs)
                        await $_getPrefetchedData<
                          Homework,
                          $HomeworksTable,
                          HomeworkResult
                        >(
                          currentTable: table,
                          referencedTable: $$HomeworksTableReferences
                              ._homeworkResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeworksTableReferences(
                                db,
                                table,
                                p0,
                              ).homeworkResultsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.homeworkId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HomeworksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HomeworksTable,
      Homework,
      $$HomeworksTableFilterComposer,
      $$HomeworksTableOrderingComposer,
      $$HomeworksTableAnnotationComposer,
      $$HomeworksTableCreateCompanionBuilder,
      $$HomeworksTableUpdateCompanionBuilder,
      (Homework, $$HomeworksTableReferences),
      Homework,
      PrefetchHooks Function({bool lessonId, bool homeworkResultsRefs})
    >;
typedef $$GroupDaysTableCreateCompanionBuilder =
    GroupDaysCompanion Function({
      required int groupId,
      required int weekday,
      required int startMinute,
      Value<int> rowid,
    });
typedef $$GroupDaysTableUpdateCompanionBuilder =
    GroupDaysCompanion Function({
      Value<int> groupId,
      Value<int> weekday,
      Value<int> startMinute,
      Value<int> rowid,
    });

final class $$GroupDaysTableReferences
    extends BaseReferences<_$AppDatabase, $GroupDaysTable, GroupDay> {
  $$GroupDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClassTableTable _groupIdTable(_$AppDatabase db) =>
      db.classTable.createAlias('group_days__group_id__class_table__id');

  $$ClassTableTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<int>('group_id')!;

    final manager = $$ClassTableTableTableManager(
      $_db,
      $_db.classTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GroupDaysTableFilterComposer
    extends Composer<_$AppDatabase, $GroupDaysTable> {
  $$GroupDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassTableTableFilterComposer get groupId {
    final $$ClassTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableFilterComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $GroupDaysTable> {
  $$GroupDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassTableTableOrderingComposer get groupId {
    final $$ClassTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableOrderingComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $GroupDaysTable> {
  $$GroupDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => column,
  );

  $$ClassTableTableAnnotationComposer get groupId {
    final $$ClassTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.classTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassTableTableAnnotationComposer(
            $db: $db,
            $table: $db.classTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupDaysTable,
          GroupDay,
          $$GroupDaysTableFilterComposer,
          $$GroupDaysTableOrderingComposer,
          $$GroupDaysTableAnnotationComposer,
          $$GroupDaysTableCreateCompanionBuilder,
          $$GroupDaysTableUpdateCompanionBuilder,
          (GroupDay, $$GroupDaysTableReferences),
          GroupDay,
          PrefetchHooks Function({bool groupId})
        > {
  $$GroupDaysTableTableManager(_$AppDatabase db, $GroupDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GroupDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GroupDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GroupDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> groupId = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GroupDaysCompanion(
                groupId: groupId,
                weekday: weekday,
                startMinute: startMinute,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int groupId,
                required int weekday,
                required int startMinute,
                Value<int> rowid = const Value.absent(),
              }) => GroupDaysCompanion.insert(
                groupId: groupId,
                weekday: weekday,
                startMinute: startMinute,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GroupDaysTable, GroupDay>(table),
                  $$GroupDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({groupId = false}) {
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
                    if (groupId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.groupId,
                                referencedTable: $$GroupDaysTableReferences
                                    ._groupIdTable(db),
                                referencedColumn: $$GroupDaysTableReferences
                                    ._groupIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$GroupDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupDaysTable,
      GroupDay,
      $$GroupDaysTableFilterComposer,
      $$GroupDaysTableOrderingComposer,
      $$GroupDaysTableAnnotationComposer,
      $$GroupDaysTableCreateCompanionBuilder,
      $$GroupDaysTableUpdateCompanionBuilder,
      (GroupDay, $$GroupDaysTableReferences),
      GroupDay,
      PrefetchHooks Function({bool groupId})
    >;
typedef $$ExamTableTableCreateCompanionBuilder =
    ExamTableCompanion Function({
      Value<int> id,
      required int lessonId,
      required String title,
      required double maxScore,
    });
typedef $$ExamTableTableUpdateCompanionBuilder =
    ExamTableCompanion Function({
      Value<int> id,
      Value<int> lessonId,
      Value<String> title,
      Value<double> maxScore,
    });

final class $$ExamTableTableReferences
    extends BaseReferences<_$AppDatabase, $ExamTableTable, ExamTableData> {
  $$ExamTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LessonsTableTable _lessonIdTable(_$AppDatabase db) =>
      db.lessonsTable.createAlias('exam_table__lesson_id__lessons_table__id');

  $$LessonsTableTableProcessedTableManager get lessonId {
    final $_column = $_itemColumn<int>('lesson_id')!;

    final manager = $$LessonsTableTableTableManager(
      $_db,
      $_db.lessonsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExamTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExamTableTable> {
  $$ExamTableTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnFilters(column),
  );

  $$LessonsTableTableFilterComposer get lessonId {
    final $$LessonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableFilterComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamTableTable> {
  $$ExamTableTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnOrderings(column),
  );

  $$LessonsTableTableOrderingComposer get lessonId {
    final $$LessonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamTableTable> {
  $$ExamTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get maxScore =>
      $composableBuilder(column: $table.maxScore, builder: (column) => column);

  $$LessonsTableTableAnnotationComposer get lessonId {
    final $$LessonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamTableTable,
          ExamTableData,
          $$ExamTableTableFilterComposer,
          $$ExamTableTableOrderingComposer,
          $$ExamTableTableAnnotationComposer,
          $$ExamTableTableCreateCompanionBuilder,
          $$ExamTableTableUpdateCompanionBuilder,
          (ExamTableData, $$ExamTableTableReferences),
          ExamTableData,
          PrefetchHooks Function({bool lessonId})
        > {
  $$ExamTableTableTableManager(_$AppDatabase db, $ExamTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lessonId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<double> maxScore = const Value.absent(),
              }) => ExamTableCompanion(
                id: id,
                lessonId: lessonId,
                title: title,
                maxScore: maxScore,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int lessonId,
                required String title,
                required double maxScore,
              }) => ExamTableCompanion.insert(
                id: id,
                lessonId: lessonId,
                title: title,
                maxScore: maxScore,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamTableTable, ExamTableData>(table),
                  $$ExamTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lessonId = false}) {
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
                    if (lessonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lessonId,
                                referencedTable: $$ExamTableTableReferences
                                    ._lessonIdTable(db),
                                referencedColumn: $$ExamTableTableReferences
                                    ._lessonIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ExamTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamTableTable,
      ExamTableData,
      $$ExamTableTableFilterComposer,
      $$ExamTableTableOrderingComposer,
      $$ExamTableTableAnnotationComposer,
      $$ExamTableTableCreateCompanionBuilder,
      $$ExamTableTableUpdateCompanionBuilder,
      (ExamTableData, $$ExamTableTableReferences),
      ExamTableData,
      PrefetchHooks Function({bool lessonId})
    >;
typedef $$LessonRecordsTableCreateCompanionBuilder =
    LessonRecordsCompanion Function({
      required int lessonId,
      required int studentId,
      Value<Attendance?> attendance,
      Value<Attitude?> attitude,
      Value<int> rowid,
    });
typedef $$LessonRecordsTableUpdateCompanionBuilder =
    LessonRecordsCompanion Function({
      Value<int> lessonId,
      Value<int> studentId,
      Value<Attendance?> attendance,
      Value<Attitude?> attitude,
      Value<int> rowid,
    });

final class $$LessonRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $LessonRecordsTable, LessonRecord> {
  $$LessonRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LessonsTableTable _lessonIdTable(_$AppDatabase db) => db.lessonsTable
      .createAlias('lesson_records__lesson_id__lessons_table__id');

  $$LessonsTableTableProcessedTableManager get lessonId {
    final $_column = $_itemColumn<int>('lesson_id')!;

    final manager = $$LessonsTableTableTableManager(
      $_db,
      $_db.lessonsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StudentTableTable _studentIdTable(_$AppDatabase db) => db.studentTable
      .createAlias('lesson_records__student_id__student_table__id');

  $$StudentTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentTableTableTableManager(
      $_db,
      $_db.studentTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LessonRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $LessonRecordsTable> {
  $$LessonRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<Attendance?, Attendance, String>
  get attendance => $composableBuilder(
    column: $table.attendance,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Attitude?, Attitude, String> get attitude =>
      $composableBuilder(
        column: $table.attitude,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$LessonsTableTableFilterComposer get lessonId {
    final $$LessonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableFilterComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableFilterComposer get studentId {
    final $$StudentTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableFilterComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonRecordsTable> {
  $$LessonRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get attendance => $composableBuilder(
    column: $table.attendance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attitude => $composableBuilder(
    column: $table.attitude,
    builder: (column) => ColumnOrderings(column),
  );

  $$LessonsTableTableOrderingComposer get lessonId {
    final $$LessonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableOrderingComposer get studentId {
    final $$StudentTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonRecordsTable> {
  $$LessonRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<Attendance?, String> get attendance =>
      $composableBuilder(
        column: $table.attendance,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Attitude?, String> get attitude =>
      $composableBuilder(column: $table.attitude, builder: (column) => column);

  $$LessonsTableTableAnnotationComposer get lessonId {
    final $$LessonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessonsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableAnnotationComposer get studentId {
    final $$StudentTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonRecordsTable,
          LessonRecord,
          $$LessonRecordsTableFilterComposer,
          $$LessonRecordsTableOrderingComposer,
          $$LessonRecordsTableAnnotationComposer,
          $$LessonRecordsTableCreateCompanionBuilder,
          $$LessonRecordsTableUpdateCompanionBuilder,
          (LessonRecord, $$LessonRecordsTableReferences),
          LessonRecord,
          PrefetchHooks Function({bool lessonId, bool studentId})
        > {
  $$LessonRecordsTableTableManager(_$AppDatabase db, $LessonRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> lessonId = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<Attendance?> attendance = const Value.absent(),
                Value<Attitude?> attitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonRecordsCompanion(
                lessonId: lessonId,
                studentId: studentId,
                attendance: attendance,
                attitude: attitude,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int lessonId,
                required int studentId,
                Value<Attendance?> attendance = const Value.absent(),
                Value<Attitude?> attitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonRecordsCompanion.insert(
                lessonId: lessonId,
                studentId: studentId,
                attendance: attendance,
                attitude: attitude,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonRecordsTable, LessonRecord>(table),
                  $$LessonRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lessonId = false, studentId = false}) {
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
                    if (lessonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lessonId,
                                referencedTable: $$LessonRecordsTableReferences
                                    ._lessonIdTable(db),
                                referencedColumn: $$LessonRecordsTableReferences
                                    ._lessonIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable: $$LessonRecordsTableReferences
                                    ._studentIdTable(db),
                                referencedColumn: $$LessonRecordsTableReferences
                                    ._studentIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$LessonRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonRecordsTable,
      LessonRecord,
      $$LessonRecordsTableFilterComposer,
      $$LessonRecordsTableOrderingComposer,
      $$LessonRecordsTableAnnotationComposer,
      $$LessonRecordsTableCreateCompanionBuilder,
      $$LessonRecordsTableUpdateCompanionBuilder,
      (LessonRecord, $$LessonRecordsTableReferences),
      LessonRecord,
      PrefetchHooks Function({bool lessonId, bool studentId})
    >;
typedef $$HomeworkResultsTableCreateCompanionBuilder =
    HomeworkResultsCompanion Function({
      required int homeworkId,
      required int studentId,
      required HomeworkStatus status,
      Value<int> rowid,
    });
typedef $$HomeworkResultsTableUpdateCompanionBuilder =
    HomeworkResultsCompanion Function({
      Value<int> homeworkId,
      Value<int> studentId,
      Value<HomeworkStatus> status,
      Value<int> rowid,
    });

final class $$HomeworkResultsTableReferences
    extends
        BaseReferences<_$AppDatabase, $HomeworkResultsTable, HomeworkResult> {
  $$HomeworkResultsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HomeworksTable _homeworkIdTable(_$AppDatabase db) =>
      db.homeworks.createAlias('homework_results__homework_id__homeworks__id');

  $$HomeworksTableProcessedTableManager get homeworkId {
    final $_column = $_itemColumn<int>('homework_id')!;

    final manager = $$HomeworksTableTableManager(
      $_db,
      $_db.homeworks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_homeworkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StudentTableTable _studentIdTable(_$AppDatabase db) => db.studentTable
      .createAlias('homework_results__student_id__student_table__id');

  $$StudentTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentTableTableTableManager(
      $_db,
      $_db.studentTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HomeworkResultsTableFilterComposer
    extends Composer<_$AppDatabase, $HomeworkResultsTable> {
  $$HomeworkResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<HomeworkStatus, HomeworkStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$HomeworksTableFilterComposer get homeworkId {
    final $$HomeworksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.homeworkId,
      referencedTable: $db.homeworks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworksTableFilterComposer(
            $db: $db,
            $table: $db.homeworks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableFilterComposer get studentId {
    final $$StudentTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableFilterComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeworkResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $HomeworkResultsTable> {
  $$HomeworkResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$HomeworksTableOrderingComposer get homeworkId {
    final $$HomeworksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.homeworkId,
      referencedTable: $db.homeworks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworksTableOrderingComposer(
            $db: $db,
            $table: $db.homeworks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableOrderingComposer get studentId {
    final $$StudentTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeworkResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HomeworkResultsTable> {
  $$HomeworkResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<HomeworkStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$HomeworksTableAnnotationComposer get homeworkId {
    final $$HomeworksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.homeworkId,
      referencedTable: $db.homeworks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeworksTableAnnotationComposer(
            $db: $db,
            $table: $db.homeworks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableTableAnnotationComposer get studentId {
    final $$StudentTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeworkResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HomeworkResultsTable,
          HomeworkResult,
          $$HomeworkResultsTableFilterComposer,
          $$HomeworkResultsTableOrderingComposer,
          $$HomeworkResultsTableAnnotationComposer,
          $$HomeworkResultsTableCreateCompanionBuilder,
          $$HomeworkResultsTableUpdateCompanionBuilder,
          (HomeworkResult, $$HomeworkResultsTableReferences),
          HomeworkResult,
          PrefetchHooks Function({bool homeworkId, bool studentId})
        > {
  $$HomeworkResultsTableTableManager(
    _$AppDatabase db,
    $HomeworkResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HomeworkResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HomeworkResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HomeworkResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> homeworkId = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<HomeworkStatus> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HomeworkResultsCompanion(
                homeworkId: homeworkId,
                studentId: studentId,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int homeworkId,
                required int studentId,
                required HomeworkStatus status,
                Value<int> rowid = const Value.absent(),
              }) => HomeworkResultsCompanion.insert(
                homeworkId: homeworkId,
                studentId: studentId,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HomeworkResultsTable, HomeworkResult>(table),
                  $$HomeworkResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({homeworkId = false, studentId = false}) {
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
                    if (homeworkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.homeworkId,
                                referencedTable:
                                    $$HomeworkResultsTableReferences
                                        ._homeworkIdTable(db),
                                referencedColumn:
                                    $$HomeworkResultsTableReferences
                                        ._homeworkIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$HomeworkResultsTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$HomeworkResultsTableReferences
                                        ._studentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$HomeworkResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HomeworkResultsTable,
      HomeworkResult,
      $$HomeworkResultsTableFilterComposer,
      $$HomeworkResultsTableOrderingComposer,
      $$HomeworkResultsTableAnnotationComposer,
      $$HomeworkResultsTableCreateCompanionBuilder,
      $$HomeworkResultsTableUpdateCompanionBuilder,
      (HomeworkResult, $$HomeworkResultsTableReferences),
      HomeworkResult,
      PrefetchHooks Function({bool homeworkId, bool studentId})
    >;
typedef $$ExamScoresTableCreateCompanionBuilder =
    ExamScoresCompanion Function({
      required int examId,
      required int studentId,
      required double score,
      Value<int> rowid,
    });
typedef $$ExamScoresTableUpdateCompanionBuilder =
    ExamScoresCompanion Function({
      Value<int> examId,
      Value<int> studentId,
      Value<double> score,
      Value<int> rowid,
    });

final class $$ExamScoresTableReferences
    extends BaseReferences<_$AppDatabase, $ExamScoresTable, ExamScore> {
  $$ExamScoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExamTableTable _examIdTable(_$AppDatabase db) =>
      db.examTable.createAlias('exam_scores__exam_id__exam_table__id');

  $$ExamTableTableProcessedTableManager get examId {
    final $_column = $_itemColumn<int>('exam_id')!;

    final manager = $$ExamTableTableTableManager(
      $_db,
      $_db.examTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExamTableTable _studentIdTable(_$AppDatabase db) =>
      db.examTable.createAlias('exam_scores__student_id__exam_table__id');

  $$ExamTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$ExamTableTableTableManager(
      $_db,
      $_db.examTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExamScoresTableFilterComposer
    extends Composer<_$AppDatabase, $ExamScoresTable> {
  $$ExamScoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  $$ExamTableTableFilterComposer get examId {
    final $$ExamTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableFilterComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExamTableTableFilterComposer get studentId {
    final $$ExamTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableFilterComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamScoresTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamScoresTable> {
  $$ExamScoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExamTableTableOrderingComposer get examId {
    final $$ExamTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableOrderingComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExamTableTableOrderingComposer get studentId {
    final $$ExamTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableOrderingComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamScoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamScoresTable> {
  $$ExamScoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  $$ExamTableTableAnnotationComposer get examId {
    final $$ExamTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableAnnotationComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExamTableTableAnnotationComposer get studentId {
    final $$ExamTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.examTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTableTableAnnotationComposer(
            $db: $db,
            $table: $db.examTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamScoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamScoresTable,
          ExamScore,
          $$ExamScoresTableFilterComposer,
          $$ExamScoresTableOrderingComposer,
          $$ExamScoresTableAnnotationComposer,
          $$ExamScoresTableCreateCompanionBuilder,
          $$ExamScoresTableUpdateCompanionBuilder,
          (ExamScore, $$ExamScoresTableReferences),
          ExamScore,
          PrefetchHooks Function({bool examId, bool studentId})
        > {
  $$ExamScoresTableTableManager(_$AppDatabase db, $ExamScoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamScoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamScoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamScoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> examId = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<double> score = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExamScoresCompanion(
                examId: examId,
                studentId: studentId,
                score: score,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int examId,
                required int studentId,
                required double score,
                Value<int> rowid = const Value.absent(),
              }) => ExamScoresCompanion.insert(
                examId: examId,
                studentId: studentId,
                score: score,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamScoresTable, ExamScore>(table),
                  $$ExamScoresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examId = false, studentId = false}) {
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
                    if (examId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.examId,
                                referencedTable: $$ExamScoresTableReferences
                                    ._examIdTable(db),
                                referencedColumn: $$ExamScoresTableReferences
                                    ._examIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable: $$ExamScoresTableReferences
                                    ._studentIdTable(db),
                                referencedColumn: $$ExamScoresTableReferences
                                    ._studentIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ExamScoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamScoresTable,
      ExamScore,
      $$ExamScoresTableFilterComposer,
      $$ExamScoresTableOrderingComposer,
      $$ExamScoresTableAnnotationComposer,
      $$ExamScoresTableCreateCompanionBuilder,
      $$ExamScoresTableUpdateCompanionBuilder,
      (ExamScore, $$ExamScoresTableReferences),
      ExamScore,
      PrefetchHooks Function({bool examId, bool studentId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClassTableTableTableManager get classTable =>
      $$ClassTableTableTableManager(_db, _db.classTable);
  $$StudentTableTableTableManager get studentTable =>
      $$StudentTableTableTableManager(_db, _db.studentTable);
  $$LessonsTableTableTableManager get lessonsTable =>
      $$LessonsTableTableTableManager(_db, _db.lessonsTable);
  $$HomeworksTableTableManager get homeworks =>
      $$HomeworksTableTableManager(_db, _db.homeworks);
  $$GroupDaysTableTableManager get groupDays =>
      $$GroupDaysTableTableManager(_db, _db.groupDays);
  $$ExamTableTableTableManager get examTable =>
      $$ExamTableTableTableManager(_db, _db.examTable);
  $$LessonRecordsTableTableManager get lessonRecords =>
      $$LessonRecordsTableTableManager(_db, _db.lessonRecords);
  $$HomeworkResultsTableTableManager get homeworkResults =>
      $$HomeworkResultsTableTableManager(_db, _db.homeworkResults);
  $$ExamScoresTableTableManager get examScores =>
      $$ExamScoresTableTableManager(_db, _db.examScores);
}
