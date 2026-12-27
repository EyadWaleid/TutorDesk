import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/Student/AddStudentView.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import '../../../../../generated/assets.dart';
import '../../Model/Student.dart';
import 'ShareStudentDataViaWhatsAppView.dart';

class StudentTab extends StatefulWidget {
  const StudentTab({super.key});

  @override
  State<StudentTab> createState() => _StudentTabState();
}

class _StudentTabState extends State<StudentTab> {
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text("Students ( ${_students.length} )",style: TextStyle(fontSize: 14.sp,color: themeColor?.primaryBlack,fontWeight: FontWeight.bold),),
                Spacer(),
                SizedBox(
                  height: 30.h,
                   width: 120.w,
                  child: MaterialButton(onPressed: ()=> showModalBottomSheet(context:context , builder: (context) =>  AddStudentView(),
                    isScrollControlled: true, // allows a tall sheet
                    useSafeArea: true,        // stays clear of the status bar
                    showDragHandle: true,     // the small grey bar on top
                    backgroundColor: Colors.white,), color: themeColor?.primaryColour ,elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(99.sp))), child: Row(children: [
                    Icon(Icons.person_add_alt_1_outlined,size: 16.sp,color: Colors.white,),
                    SizedBox(width: 5.w,),
                    Text("Add student",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.white),),
                  ],)),
                )

              ],
            ),
            SizedBox(height: 20.h),
            ListView.separated(
              shrinkWrap: true,
              itemCount: _students.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final student = _students[index];
                return StudentItem(themeColor, student, index);
              },
            ),
            SizedBox(height: 10.h),
            Text("Swipe a student left to delete" ,style: TextStyle(fontSize: 12.sp,color: themeColor?.textGrey),)
          ],
        ),
      ),
    );
  }

  Dismissible StudentItem(TutorDeskColours? themeColor, Student student, int index , ) {
    return Dismissible(
                background:  Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20.w),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12.r),   // same radius as the card
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.white),
                ),
                key: ValueKey(student.phone),
                child:  Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: themeColor!.primaryBlack.withOpacity(0.08) ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundColor: student.color,
                        child: Text(student.name[0], style: TextStyle(color: Colors.white, fontSize: 16.sp)),
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(student.name, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: themeColor?.primaryBlack)),
                          SizedBox(height: 4.h),
                          Text(student.phone, style: TextStyle(fontSize: 12.sp, color: themeColor?.textGrey)),
                        ],
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () => showModalBottomSheet(context:context , builder: (context) =>  ShareStudentDataViaWhatsAppView(),
                          isScrollControlled: true, // allows a tall sheet
                          useSafeArea: true,        // stays clear of the status bar
                          showDragHandle: true,     // the small grey bar on top
                          backgroundColor: Colors.white,) ,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: themeColor?.primaryLightGreen,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Assets.core.assets.images.whatsApp.svg(
                              width: 5.w,
                              height: 5.h,
                              fit: BoxFit.contain
                          ),
                        ),
                      ),
                    ],
                  ),
                ) ,
                onDismissed: (direction) {
                    setState(() {
                      _students.removeAt(index);
                    });
                    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
                        SnackBar(
                          persist: false ,
                            content: Text('${student.name} deleted'),
                            backgroundColor: Colors.red,
                            action: SnackBarAction(
                              label: 'Undo',
                              textColor: Colors.white,
                              onPressed: () => setState(() => _students.insert(index, student)),
                            )
                    ));


                },
              );
  }
}

