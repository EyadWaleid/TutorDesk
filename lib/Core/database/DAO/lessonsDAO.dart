import 'package:drift/drift.dart';
import '../../../Screens/GroupScreen/presentation/Model/Student.dart' hide HomeworkStatus;
import '../AppDatabase.dart';
import '../tables/AssigmentTable.dart';
import '../tables/ExamTable.dart';
import '../tables/LessonRecords.dart';
import '../tables/LessonsTable.dart';
import '../tables/StudentTable.dart';
import '../tables/enum.dart';
// also import your table and enum files

part 'lessonsDAO.g.dart';

class StudentSheet {
  StudentSheet(this.student, this.record, this.homework, this.scores);
  final StudentTableData student;
  final LessonRecord? record;             // attendance and attitude
  final Map<int, HomeworkStatus> homework; // homeworkId -> status
  final Map<int, double> scores;           // examId -> score
}

class LessonSheet {
  LessonSheet(this.homeworks, this.exams, this.students);
  final List<Homework> homeworks;
  final List<ExamTableData> exams;
  final List<StudentSheet> students;
}

@DriftAccessor(tables: [
  StudentTable, LessonsTable, LessonRecords, Homeworks,
  HomeworkResults, ExamTable, ExamScores,
])
class LessonDao extends DatabaseAccessor<AppDatabase> with _$LessonDaoMixin {
  LessonDao(super.db);

  // ---------- Save, one thing at a time ----------

  Future<void> saveAttendance(int lessonId, int studentId, Attendance value) =>
      into(lessonRecords).insertOnConflictUpdate(
        LessonRecordsCompanion.insert(
          lessonId: lessonId,
          studentId: studentId,
          attendance: Value(value),
        ),
      );

  Future<void> saveAttitude(int lessonId, int studentId, Attitude value) =>
      into(lessonRecords).insertOnConflictUpdate(
        LessonRecordsCompanion.insert(
          lessonId: lessonId,
          studentId: studentId,
          attitude: Value(value),
        ),
      );

  Future<int> createHomework(int lessonId, String title) =>
      into(homeworks).insert(
        HomeworksCompanion.insert(lessonId: lessonId, title: title),
      );

  Future<void> saveHomeworkResult(
      int homeworkId, int studentId, HomeworkStatus status) =>
      into(homeworkResults).insertOnConflictUpdate(
        HomeworkResultsCompanion.insert(
          homeworkId: homeworkId,
          studentId: studentId,
          status: status,
        ),
      );

  Future<int> createExam(int lessonId, String title, double maxScore) =>
      into(examTable).insert(
        ExamTableCompanion.insert(
          lessonId: lessonId,
          title: title,
          maxScore: maxScore,
        ),
      );

  Future<void> saveExamScore(int examId, int studentId, double score) =>
      into(examScores).insertOnConflictUpdate(
        ExamScoresCompanion.insert(
          examId: examId,
          studentId: studentId,
          score: score,
        ),
      );

  // ---------- Read the whole lesson ----------

  // Reloads whenever one of these tables changes
  Stream<LessonSheet> watchLessonSheet(int lessonId) {
    return customSelect('SELECT 1', readsFrom: {
      studentTable, lessonsTable, lessonRecords, homeworks,
      homeworkResults, examTable, examScores,
    }).watch().asyncMap((_) => _loadSheet(lessonId));
  }

  Future<LessonSheet> _loadSheet(int lessonId) async {
    final lesson = await (select(lessonsTable)
      ..where((l) => l.id.equals(lessonId)))
        .getSingle();

    final records = await (select(lessonRecords)
      ..where((r) => r.lessonId.equals(lessonId)))
        .get();

    // Current group students, plus anyone already recorded in this lesson
    final recordedIds = records.map((r) => r.studentId).toList();
    final students = await (select(studentTable)
      ..where((s) =>
      s.classId.equals(lesson.classId) | s.id.isIn(recordedIds))
      ..orderBy([(s) => OrderingTerm.asc(s.name)]))
        .get();

    final lessonHomeworks = await (select(homeworks)
      ..where((h) => h.lessonId.equals(lessonId)))
        .get();
    final exams = await (select(examTable)
      ..where((e) => e.lessonId.equals(lessonId)))
        .get();

    final results = await (select(homeworkResults)
      ..where((r) =>
          r.homeworkId.isIn(lessonHomeworks.map((h) => h.id))))
        .get();
    final scores = await (select(examScores)
      ..where((s) => s.examId.isIn(exams.map((e) => e.id))))
        .get();

    final recordByStudent = {for (final r in records) r.studentId: r};

    return LessonSheet(lessonHomeworks, exams, [
      for (final student in students)
        StudentSheet(
          student,
          recordByStudent[student.id],
          {
            for (final r in results)
              if (r.studentId == student.id) r.homeworkId: r.status,
          },
          {
            for (final s in scores)
              if (s.studentId == student.id) s.examId: s.score,
          },
        ),
    ]);
  }
}