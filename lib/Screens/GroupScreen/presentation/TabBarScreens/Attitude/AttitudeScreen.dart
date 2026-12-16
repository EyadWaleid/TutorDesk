import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Style/coloursExtention.dart';
import '../../Model/Student.dart';
import '../GroupCalender.dart';
import '../StudentAttendentItem.dart';
import '../HomeWork/HomeworkSummary.dart';
import '../ToggleOption.dart';

class AttitudeScreen extends StatefulWidget {
  const AttitudeScreen({super.key});

  @override
  State<AttitudeScreen> createState() => _AttitudeScreenState();
}

class _AttitudeScreenState extends State<AttitudeScreen> {
  final List<Student> _students = [
    Student(name: 'Ahmed Al-Rashidi', phone: '+966501234567', color: const Color(0xFF0D9488)),
    Student(name: 'Fatima Al-Zahra', phone: '+966509876543', color: const Color(0xFF6C63FF)),
    Student(name: 'Mohammed Al-Otaibi', phone: '+966503456789', color: const Color(0xFF10B981)),
    Student(name: 'Sara Al-Ghamdi', phone: '+966505678901', color: const Color(0xFFFF9800)),
  ];

  void _setStatus(Student student, AttitudeStatus status) {
    setState(() => student.attitudeStatus = status);
  }
  void _markAllAsGood(){
    setState(() {
      for (var student in _students) {
        student.attitudeStatus =AttitudeStatus.good;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension< TutorDeskColours>();
    return    Scaffold(
      backgroundColor: themeColor?.backgroundColour,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GroupCalender(themeColor: themeColor) ,
                SizedBox(height: 16.h,),
                HomeworkSummary(present: 5, absent: 0, late: 0, labels: ["Excellent" , "Good", "Poor"],icons: [Icons.star_border_purple500_sharp , Icons.thumb_up_alt_outlined , Icons.warning_amber ],),
                SizedBox(height: 12.h,),
                Row(
                  children: [
                    Text("Students ( ${_students.length} )",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    Spacer(),
                    TextButton(onPressed: (){
                      _markAllAsGood();
                    }, child: Row(children: [
                      Icon(Icons.thumb_up_alt_outlined,size: 16.sp,color: themeColor?.primaryColour,),
                      SizedBox(width: 5.w,),
                      Text("Make all good",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: themeColor?.primaryColour),),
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
                      itemCount: _students.length,
                      separatorBuilder: (context, index) => Divider(height: 1, thickness: 1, color: themeColor.primaryBlack.withOpacity(0.06)) ,
                      itemBuilder: (context, index) => StudentAttendentItem(student: _students[index], onChanged: (status) => _setStatus(_students[index],status), options: [
                        ToggleOption<AttitudeStatus>( AttitudeStatus.excellent , iconData: Icons.star_border_purple500_sharp ),
                        ToggleOption<AttitudeStatus>( AttitudeStatus.good , iconData:  Icons.thumb_up_alt_outlined),
                        ToggleOption<AttitudeStatus>(AttitudeStatus.poor, iconData: Icons.warning_amber),
                      ], value: _students[index].attitudeStatus,) ),
                )
              ],
            ),
          ),
        ),
      ),
    ) ;
  }
}
