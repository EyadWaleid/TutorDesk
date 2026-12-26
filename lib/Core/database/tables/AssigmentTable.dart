import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/LessonsTable.dart';

class AssignmentTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  BoolColumn get isDone => boolean()();
  TextColumn get date => text()();
}


