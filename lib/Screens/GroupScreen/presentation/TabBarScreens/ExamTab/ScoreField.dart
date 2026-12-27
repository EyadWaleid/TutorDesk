import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Style/coloursExtention.dart';

class ScoreField extends StatelessWidget {
  const ScoreField({
    super.key,
    required this.invalid,
    required this.onChanged,
  });

  final bool invalid;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>()!;
    return SizedBox(
      width: 64.w,
      height: 40.h,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: invalid ? Colors.red : themeColor.primaryBlack,
        ),
        decoration: InputDecoration(
          hintText: '–',
          hintStyle: TextStyle(color: themeColor.textGrey),
          isDense: true,
          filled: true,
          fillColor: themeColor.primaryBlack.withOpacity(0.06),
          contentPadding: EdgeInsets.symmetric(vertical: 10.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: invalid
                ? const BorderSide(color: Colors.red)
                : BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: invalid ? Colors.red : themeColor.primaryColour,
            ),
          ),
        ),
        onChanged: (text) => onChanged(int.tryParse(text)),
      ),
    );
  }
}