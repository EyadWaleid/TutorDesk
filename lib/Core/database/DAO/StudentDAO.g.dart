// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'StudentDAO.dart';

// ignore_for_file: type=lint
mixin _$StudentDaoMixin on DatabaseAccessor<AppDatabase> {
  $ClassTableTable get classTable => attachedDatabase.classTable;
  $StudentTableTable get studentTable => attachedDatabase.studentTable;
  $LessonsTableTable get lessonsTable => attachedDatabase.lessonsTable;
  $LessonRecordsTable get lessonRecords => attachedDatabase.lessonRecords;
  $HomeworksTable get homeworks => attachedDatabase.homeworks;
  $HomeworkResultsTable get homeworkResults => attachedDatabase.homeworkResults;
  $ExamTableTable get examTable => attachedDatabase.examTable;
  $ExamScoresTable get examScores => attachedDatabase.examScores;
  StudentDaoManager get managers => StudentDaoManager(this);
}

class StudentDaoManager {
  final _$StudentDaoMixin _db;
  StudentDaoManager(this._db);
  $$ClassTableTableTableManager get classTable =>
      $$ClassTableTableTableManager(_db.attachedDatabase, _db.classTable);
  $$StudentTableTableTableManager get studentTable =>
      $$StudentTableTableTableManager(_db.attachedDatabase, _db.studentTable);
  $$LessonsTableTableTableManager get lessonsTable =>
      $$LessonsTableTableTableManager(_db.attachedDatabase, _db.lessonsTable);
  $$LessonRecordsTableTableManager get lessonRecords =>
      $$LessonRecordsTableTableManager(_db.attachedDatabase, _db.lessonRecords);
  $$HomeworksTableTableManager get homeworks =>
      $$HomeworksTableTableManager(_db.attachedDatabase, _db.homeworks);
  $$HomeworkResultsTableTableManager get homeworkResults =>
      $$HomeworkResultsTableTableManager(
        _db.attachedDatabase,
        _db.homeworkResults,
      );
  $$ExamTableTableTableManager get examTable =>
      $$ExamTableTableTableManager(_db.attachedDatabase, _db.examTable);
  $$ExamScoresTableTableManager get examScores =>
      $$ExamScoresTableTableManager(_db.attachedDatabase, _db.examScores);
}
