import '../../../../Core/database/AppDatabase.dart';
import '../../../../Core/database/DAO/classDAO.dart';

class Sessions {
  final int? id;
  final String name;
  final int salaryPerStudent;
  final int startTime;
  final int date;
  final String whatsAppGroup;
  Sessions({
    this.id,
    required this.name,
    required this.salaryPerStudent,
    required this.startTime,
    required this.date,
    required this.whatsAppGroup,
  });


  // // Mapping from Drift DB Data Class to Domain Model
  // factory Sessions.fromDataClass(GroupWithDays data) {
  //   return Sessions(
  //     id: data.group.id,
  //     name: data.group.name,
  //     salaryPerStudent: data.group.salaryPerStudent,
  //     startTime:formatTime(data.days[0].startMinute),
  //     date: data.days[0].weekday,
  //     whatsAppGroup: data.group.whatsAppGroup,
  //   );
  // }
}