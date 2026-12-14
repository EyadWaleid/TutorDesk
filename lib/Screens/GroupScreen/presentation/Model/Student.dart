import 'dart:ui';

enum AttendanceStatus { present, late, absent }
enum HomeworkStatus { done, late, missing }
enum AttitudeStatus { good, average, poor }
class Student {
  Student({
    required this.name,
    required this.phone,
    required this.color,
    this.status = AttendanceStatus.present,
    this.homeworkStatus = HomeworkStatus.done,
    this.attitudeStatus = AttitudeStatus.average,
  });

  final String name;
  final String phone;
  final Color color;
  AttendanceStatus status;
  HomeworkStatus homeworkStatus;
  AttitudeStatus attitudeStatus;
  String get initials {
    final parts = name.trim().split(' ');
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}