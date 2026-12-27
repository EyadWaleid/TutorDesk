import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Core/Style/coloursExtention.dart';

class StartTimeField extends StatefulWidget {
  const StartTimeField({super.key, required this.onChanged});
  final ValueChanged<TimeOfDay> onChanged; // reports the choice, like DaysSelector

  @override
  State<StartTimeField> createState() => _StartTimeFieldState();
}

class _StartTimeFieldState extends State<StartTimeField> {
  TimeOfDay? _time; // null = nothing chosen yet
  Future<void> _pickTime({required TutorDeskColours themeColour}) async {
    final themeColor = Theme.of(context).extension<TutorDeskColours>();

    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 18, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.white,
              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? themeColour.primaryLightGreen   // the box being edited
                    : themeColour.primaryOffWhite;    // the other box
              }),
              hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? themeColour.primaryColour       // teal numbers
                    : themeColour.primaryBlack;
              }),
              dayPeriodColor: WidgetStateColor.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? themeColour.primaryLightGreen   // chosen half
                    : Colors.transparent;             // other half
              }),
              dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? themeColour.primaryColour
                    : themeColour.textGrey;
              }),
              dialBackgroundColor: themeColour.primaryOffWhite,      // the clock face
              dialHandColor: themeColour.primaryColour,               // the hand and the circle
              entryModeIconColor: themeColour.primaryColour,          // keyboard icon
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: themeColour.primaryColour,           // Cancel / OK
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null || !mounted) return;
    setState(() => _time = picked);
    widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>();

    return InkWell(
      onTap: () => _pickTime(themeColour: themeColor!),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: themeColor?.primaryOffWhite,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Icon(Icons.access_time_outlined, size: 18, color: themeColor?.textGrey),
            SizedBox(width: 10.w),
            Text(
              _time?.format(context) ?? 'Select start time',
              style: TextStyle(
                fontSize: 14.sp,
                color: _time == null ? themeColor?.textGrey : themeColor?.primaryBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}