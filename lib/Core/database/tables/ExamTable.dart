import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/LessonsTable.dart';

class ExamTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get lessonId => integer().references(LessonsTable, #id)();
  TextColumn get title => text()();
  RealColumn get maxScore => real()();
}
class ExamScores extends Table {
  IntColumn get examId => integer().references(ExamTable, #id)();
  IntColumn get studentId => integer().references(ExamTable, #id)();
  RealColumn get score => real()();

  @override
  Set<Column> get primaryKey => {examId, studentId};
}