import 'package:flutter/material.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Model/Student.dart';
import 'AttendanceSummary.dart';
import 'GroupCalender.dart';
import 'StatusToggle.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void _setStatus(Student student, AttendanceStatus status) {
    setState(() => student.status = status);
  }
  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return  Scaffold(
      backgroundColor: themeColor?.primaryOffWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GroupCalender(themeColor: themeColor) ,
                SizedBox(height: 16,),
                AttendanceSummary(present: 4, late: 0, absent: 0),
                SizedBox(height: 12,),
                Row(
                  children: [
                    Text("Students (4)",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    Spacer(),
                    TextButton(onPressed: () {}, child: Row(children: [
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
                    // padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 14.h),
                    itemCount: 4,
                    separatorBuilder: (context, index) => Divider(height: 1, thickness: 1, color: themeColor.primaryBlack.withOpacity(0.06)) ,
                    itemBuilder: (context, index) => Container(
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
                              Text("Ahmed Al-Rashidi",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                              SizedBox(height: 4.h,),
                              Text("+201123456789",style: TextStyle(fontSize: 11.sp,color: themeColor.textGrey),),
                            ],
                          ),
                          Spacer(),
                          StatusToggle(value:AttendanceStatus.absent , onChanged:(value) => _setStatus(Student(name: "name", phone: "dfasfdsa", color: Colors.white), value), )


                        ],
                      ),
                    ) ,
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

