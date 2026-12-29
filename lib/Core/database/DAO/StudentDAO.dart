import 'package:drift/drift.dart';
import '../AppDatabase.dart';
import '../tables/AssigmentTable.dart';
import '../tables/ExamTable.dart';
import '../tables/LessonRecords.dart';
import '../tables/LessonsTable.dart';
import '../tables/StudentTable.dart';
import '../tables/enum.dart';
// also import your files for StudentTable, LessonsTable, LessonRecords,
// HomeworkResults, ExamTable, ExamScores and the enums

part 'StudentDAO.g.dart';

class Progress {
  Progress(this.done, this.total);
  final int done;
  final int total;
}

class LastExam {
  LastExam(this.title, this.score, this.maxScore);
  final String title;
  final double score;
  final double maxScore;
}

@DriftAccessor(tables: [
  StudentTable, LessonsTable, LessonRecords,
  HomeworkResults, ExamTable, ExamScores,
])
class StudentDao extends DatabaseAccessor<AppDatabase>
    with _$StudentDaoMixin {
  StudentDao(super.db);

  // 1. Students in a group
  Stream<List<StudentTableData>> watchStudentsInGroup(int groupId) {
    return (select(studentTable)
      ..where((s) => s.classId.equals(groupId))
      ..orderBy([(s) => OrderingTerm.asc(s.name)]))
        .watch();
  }
   // 2. Total Students
  Stream<List<StudentTableData>> watchStudents() {
    return (select(studentTable).watch());
  }
  // 3. Attended lessons out of lessons where attendance was taken
  Stream<Progress> watchAttendance(int studentId) {
    final total = countAll();
    final attended = countAll(
      filter: lessonRecords.attendance
          .isInValues([Attendance.present, Attendance.late]),
    );
    final query = selectOnly(lessonRecords)
      ..addColumns([total, attended])
      ..where(lessonRecords.studentId.equals(studentId) &
      lessonRecords.attendance.isNotNull());
    return query.watchSingle().map(
          (row) => Progress(row.read(attended) ?? 0, row.read(total) ?? 0),
    );
  }

  // 4. Done homework out of checked homework
  Stream<Progress> watchHomework(int studentId) {
    final total = countAll();
    final done = countAll(
      filter: homeworkResults.status
          .isInValues([HomeworkStatus.done, HomeworkStatus.late]),
    );
    final query = selectOnly(homeworkResults)
      ..addColumns([total, done])
      ..where(homeworkResults.studentId.equals(studentId));

    return query.watchSingle().map(
          (row) => Progress(row.read(done) ?? 0, row.read(total) ?? 0),
    );
  }

  // 5. Latest exam score, or null if there's none
  Stream<LastExam?> watchLastExam(int studentId) {
    final query = select(examScores).join([
      innerJoin(examTable, examTable.id.equalsExp(examScores.examId)),
      innerJoin(lessonsTable, lessonsTable.id.equalsExp(examTable.lessonId)),
    ])
      ..where(examScores.studentId.equals(studentId))
      ..orderBy([
        OrderingTerm.desc(lessonsTable.date),
        OrderingTerm.desc(examTable.id),
      ])
      ..limit(1);
    return query.watchSingleOrNull().map((row) {
      if (row == null) return null;
      final exam = row.readTable(examTable);
      return LastExam(
        exam.title,
        row.readTable(examScores).score,
        exam.maxScore,
      );
    });
  }
}