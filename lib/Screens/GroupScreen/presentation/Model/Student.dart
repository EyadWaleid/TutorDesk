import 'dart:ui';

enum AttendanceStatus { present, late, absent }
enum HomeworkStatus { done, late, missing }

class Student {
  Student({
    required this.name,
    required this.phone,
    required this.color,
    this.status = AttendanceStatus.present,
    this.homeworkStatus = HomeworkStatus.done,
  });

  final String name;
  final String phone;
  final Color color;
  AttendanceStatus status;
  HomeworkStatus homeworkStatus;
  String get initials {
    final parts = name.trim().split(' ');
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}