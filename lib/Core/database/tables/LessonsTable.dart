import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/ClassTable.dart';

class LessonsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  IntColumn get classId => integer().references(ClassTable, #id , onDelete: KeyAction.cascade)();
}

