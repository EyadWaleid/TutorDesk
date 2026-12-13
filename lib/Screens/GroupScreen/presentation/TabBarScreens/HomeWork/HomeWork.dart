import 'package:flutter/material.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/AttendenceScreen/StudentAttendentItem.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/HomeWork/HomeworkSummary.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Model/Student.dart';
import '../AttendenceScreen/AttendanceSummary.dart';
import '../AttendenceScreen/GroupCalender.dart';

class Homework extends StatelessWidget {
   Homework({super.key});
  final List<Student> _students = [
    Student(name: 'Ahmed Al-Rashidi', phone: '+966501234567', color: const Color(0xFF0D9488)),
    Student(name: 'Fatima Al-Zahra', phone: '+966509876543', color: const Color(0xFF6C63FF)),
    Student(name: 'Mohammed Al-Otaibi', phone: '+966503456789', color: const Color(0xFF10B981)),
    Student(name: 'Sara Al-Ghamdi', phone: '+966505678901', color: const Color(0xFFFF9800)),
  ];
  @override
  Widget build(BuildContext context) {

    var themeColor = Theme.of(context).extension<TutorDeskColours>();

    return Scaffold(
      backgroundColor: themeColor?.backgroundColour,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GroupCalender(themeColor: themeColor) ,
                SizedBox(height: 16,),
                HomeworkSummary(present: 5, absent: 0, late: 0,),
                SizedBox(height: 12,),
                Row(
                  children: [
                    Text("Students ( 5 )",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    Spacer(),
                    TextButton(onPressed: (){}, child: Row(children: [
                      Icon(Icons.checklist_outlined,size: 16.sp,color: themeColor?.primaryColour,),
                      SizedBox(width: 5.w,),
                      Text("Make all present",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: themeColor?.primaryColour),),

                    ],))

                  ],
                ),
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: themeColor!.primaryBlack.withOpacity(0.06)),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    separatorBuilder: (context, index) => Divider(height: 1, thickness: 1, color: themeColor.primaryBlack.withOpacity(0.06)) ,
                    itemBuilder: (context, index) => SizedBox(),
                  ),
                )


              ],
            ),
          ),
        ),
      ),
    ) ;
  }
}
