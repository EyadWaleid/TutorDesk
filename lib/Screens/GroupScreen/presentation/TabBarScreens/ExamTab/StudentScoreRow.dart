import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Style/coloursExtention.dart';
import '../../Model/Student.dart';
import 'ScoreField.dart';
class StudentScoreRow extends StatelessWidget {
  const StudentScoreRow({
    super.key,
    required this.student,
    required this.maxScore,
    required this.invalid,
    required this.onChanged,
  });

  final Student student;
  final int maxScore;
  final bool invalid;
  final ValueChanged<int?> onChanged;

  String get _initials => student.name
      .trim()
      .split(' ')
      .take(2)
      .map((p) => p[0].toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>()!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: themeColor.primaryBlack.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: student.color,
            child: Text(
              _initials,
              style: TextStyle(color: Colors.white, fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              student.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(width: 8.w),
          ScoreField(invalid: invalid, onChanged: onChanged),
          SizedBox(width: 6.w),
          Text('/$maxScore', style: TextStyle(fontSize: 12.sp, color: themeColor.textGrey)),
        ],
      ),
    );
  }
}