import 'package:drift/drift.dart';
import 'package:tutordesk/Core/database/tables/ClassTable.dart';
import '../AppDatabase.dart';

part 'classDAO.g.dart'; // must match this file's name

class GroupWithDays {
  GroupWithDays(this.group, this.days);
  final ClassTableData group;
  final List<GroupDays> days;
}

@DriftAccessor(tables: [ClassTable, GroupDays])
class StudyGroupsDao extends DatabaseAccessor<AppDatabase>
    with _$StudyGroupsDaoMixin {
  StudyGroupsDao(super.db);

  // 1. All groups with their days and times
  Stream<List<GroupWithDays>> watchAllGroups() {
    final query = select(classTable).join([
      leftOuterJoin(groupDays, groupDays.groupId.equalsExp(classTable.id)),
    ])
      ..orderBy([
        OrderingTerm.asc(classTable.name),
        OrderingTerm.asc(groupDays.weekday),
      ]);

    return query.watch().map(_combine);
  }

  // 2. Groups scheduled on a weekday, earliest first
  Stream<List<GroupWithDays>> watchGroupsForDay(int weekday) {
    final query = select(classTable).join([
      innerJoin(groupDays, groupDays.groupId.equalsExp(classTable.id)),
    ])
      ..where(groupDays.weekday.equals(weekday))
      ..orderBy([OrderingTerm.asc(groupDays.startMinute)]);

    return query.watch().map(_combine);
  }

// 3. Create a group and its days together
  Future<int> createGroup({
    required String name,
    required int salaryPerStudent,
    required String whatsAppGroup,
    required Map<int, int> days, // weekday -> startMinute
  }) {
    return transaction(() async {
      final id = await into(classTable).insert(
        ClassTableCompanion.insert(
          name: name,
          salaryPerStudent: salaryPerStudent,
          whatsAppGroup: whatsAppGroup,
        ),
      );

      for (final day in days.entries) {
        await into(groupDays).insert(
          GroupDaysCompanion.insert(
            groupId: id,
            weekday: day.key,
            startMinute: day.value,
          ),
        );
      }
      return id;
    });
  }

  // A join returns one row per day, so merge rows of the same group
  List<GroupWithDays> _combine(List<TypedResult> rows) {
    final result = <int, GroupWithDays>{};
    for (final row in rows) {
      final group = row.readTable(classTable);
      final item = result.putIfAbsent(group.id, () => GroupWithDays(group, []));
      final day = row.readTableOrNull(groupDays);
      if (day != null) item.days.add(day as GroupDays);
    }
    return result.values.toList();
  }
}