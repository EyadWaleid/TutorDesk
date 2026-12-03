import 'package:flutter/material.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import '../../Model/Student.dart';

class StatusToggle extends StatelessWidget {
  const StatusToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final AttendanceStatus value;
  final ValueChanged<AttendanceStatus> onChanged;


  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: themeColor!.primaryOffWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: themeColor!.primaryBlack.withOpacity(0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _item(AttendanceStatus.present, Icons.check_rounded , themeColor),
          _item(AttendanceStatus.late, Icons.access_time_rounded , themeColor),
          _item(AttendanceStatus.absent, Icons.close_rounded, themeColor),
        ],
      ),
    );
  }

  Widget _item(AttendanceStatus status, IconData icon, var themeColor) {
    final selected = value == status;
    return GestureDetector(
      onTap: () => onChanged(status),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 44,
        height: 40,
        decoration: BoxDecoration(
          color: selected ? themeColor?.primaryColour : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: selected ? Colors.white : themeColor?.textGrey,
        ),
      ),
    );
  }
}