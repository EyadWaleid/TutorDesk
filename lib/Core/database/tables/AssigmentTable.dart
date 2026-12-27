import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/LessonsTable.dart';
import 'package:tutordesk/Core/database/tables/StudentTable.dart';

import '../../../Screens/GroupScreen/presentation/Model/Student.dart';
class Homeworks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get lessonId => integer().references(LessonsTable, #id)();
  TextColumn get title => text()();
}
class HomeworkResults extends Table {
  IntColumn get homeworkId => integer().references(Homeworks, #id)();
  IntColumn get studentId => integer().references(StudentTable, #id)();
  TextColumn get status => textEnum<HomeworkStatus>()();

  @override
  Set<Column> get primaryKey => {homeworkId, studentId};
}