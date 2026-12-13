import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Style/coloursExtention.dart';
import '../../Model/Student.dart';
import '../ToggleOption.dart';
import 'StatusToggle.dart';

class StudentAttendentItem<T> extends StatelessWidget {
  Student student;
  final ValueChanged<T> onChanged;
  StudentAttendentItem({required this.student, required this.onChanged, required this.options, required this.value});
  List<ToggleOption<T>> options ;
  final T value;
  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>()!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 14.h),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: themeColor.primaryOffWhite,
            child: Icon(Icons.person_outline_rounded,color: themeColor.primaryBlack.withOpacity(0.3),size: 20,),
          ),
          SizedBox(width: 12.w,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(student.name,style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
              SizedBox(height: 4.h,),
              Text(student.phone,style: TextStyle(fontSize: 11.sp,color: themeColor.textGrey),),
            ],
          ),
          Spacer(),
          StatusToggle(value:value , onChanged:(value) => onChanged(value), options: options,)
          ], )
      );
  }
}
