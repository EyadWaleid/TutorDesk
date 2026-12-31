import 'package:drift/drift.dart';
import '../../../../Core/database/AppDatabase.dart';
import '../../../../Core/database/DAO/classDAO.dart';
import 'Sessions.dart';
extension ClassTableDataX on GroupWithDays {
  Sessions toSessions() {
    return Sessions(
      id: group.id,
      name: group.name,
      salaryPerStudent: group.salaryPerStudent,
      whatsAppGroup: group.whatsAppGroup,
      startTime: days[0].startMinute,
      date: days[0].weekday,
    );
  }
}
extension SessionsX on Sessions {
  GroupWithDays toGroupWithDays() {
    return GroupWithDays(ClassTableData(id: id!,
        name: name,
        salaryPerStudent: salaryPerStudent,
        whatsAppGroup: whatsAppGroup),
    [
      GroupDay(groupId: id!, weekday: date, startMinute: startTime)
    ]);
  }
}
