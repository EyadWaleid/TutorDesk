import 'package:flutter/material.dart';

import 'AttendanceScreen.dart';

class AttendanceSummary extends StatelessWidget {
  const AttendanceSummary({
    super.key,
    required this.present,
    required this.late,
    required this.absent,
  });

  final int present;
  final int late;
  final int absent;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: statCard(
              count: present,
              label: 'Present',
              icon: Icons.check_rounded,
              iconColor: const Color(0xFF0F766E),
              iconBackground: const Color(0xFFE3F1F1),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: statCard(
              count: late,
              label: 'Late',
              icon: Icons.access_time_rounded,
              iconColor: const Color(0xFFE8730C),
              iconBackground: const Color(0xFFFFF0DC),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: statCard(
              count: absent,
              label: 'Absent',
              icon: Icons.close_rounded,
              iconColor: const Color(0xFFFF1F57),
              iconBackground: const Color(0xFFFFE3E8),
            ),
          ),
        ],
      ),
    );
  }
  Container statCard({required int count, required String label, required IconData icon, required Color iconColor, required Color iconBackground}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9E7E4)),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                    color: Color(0xFF6B6963),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
