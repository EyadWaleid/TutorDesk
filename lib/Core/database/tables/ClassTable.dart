
import 'package:drift/drift.dart';

class ClassTable extends Table{
  IntColumn get id => integer().autoIncrement()();
  TextColumn get  name => text()();
  IntColumn get salaryPerStudent => integer()();
  TextColumn get whatsAppGroup => text()();
}
class GroupDays extends Table {
  IntColumn get groupId => integer().references(ClassTable, #id)();
  IntColumn get weekday => integer()();     // 1 = Monday ... 7 = Sunday, same as DateTime
  IntColumn get startMinute => integer()(); // 16:00 = 960

  @override
  Set<Column> get primaryKey => {groupId, weekday};
}