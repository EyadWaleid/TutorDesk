import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/LessonsTable.dart';
import 'package:tutordesk/Core/database/tables/StudentTable.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/Student/StudentTab.dart';

import 'enum.dart';

class LessonRecords extends Table {
  IntColumn get lessonId => integer().references(LessonsTable, #id)();
  IntColumn get studentId => integer().references(StudentTable, #id)();
  TextColumn get attendance => textEnum<Attendance>().nullable()();
  TextColumn get attitude => textEnum<Attitude>().nullable()();
  @override
  Set<Column> get primaryKey => {lessonId, studentId};
}
