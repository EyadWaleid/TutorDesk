import 'dart:ui';

enum AttendanceStatus { present, late, absent }

class Student {
  Student({
    required this.name,
    required this.phone,
    required this.color,
    this.status = AttendanceStatus.present,
  });

  final String name;
  final String phone;
  final Color color;
  AttendanceStatus status;

  String get initials {
    final parts = name.trim().split(' ');
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}