import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/AttendenceScreen/AttendanceScreen.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/ExamTab/ExamTab.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/HomeWork/HomeWork.dart';

import '../../../Core/Style/coloursExtention.dart';
import 'TabBarScreens/AttitudeTab/AttitudeScreen.dart';
import 'TabBarScreens/GroupCalender.dart';
import 'TabBarScreens/Student/StudentTab.dart';
class DetailGroup extends StatelessWidget {
   DetailGroup({super.key});
  static const _tabs = ['Student','Attendance', 'Homework', 'Attitude', 'Exam'  ];
  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>();

    return  SafeArea(
      child: DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          backgroundColor: themeColor?.backgroundColour,
          body: Column(
            children: [
            DetailGroupAppBar(themeColor),
              ColoredBox(
                color: Colors.white,
                child: TabBar(
                  tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  labelColor: themeColor?.primaryColour ,
                  indicatorColor: themeColor?.primaryColour,
                  unselectedLabelColor: themeColor?.textGrey,
                ),
              ) ,
              SizedBox(height: 16.h,),
              Calender(themeColor),
              Expanded(
                child: TabBarView(
                  children: [

                   StudentTab(),
                    AttendanceScreen(),
                    Homework(),
                   AttitudeScreen(),
                  ExamTab()
                  ],
                ),
              ),
              SavingButton(themeColor)
          ],),
        ),
      ),
    );
  }

  Builder Calender(TutorDeskColours? themeColor) {
    return Builder(
              builder: (context) {
                final tabController = DefaultTabController.of(context);

                return ListenableBuilder(
                  listenable: tabController,
                  builder: (BuildContext context, Widget? child) {
                    if(tabController.index != 0  ){
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GroupCalender(themeColor: themeColor),
                      );
                    }
                    return SizedBox(
                      height: 0,
                    );

                  },

                );
              }
            );
  }

  Builder SavingButton(TutorDeskColours? themeColor) {
    return Builder(
              builder: (context) {
                final tabController = DefaultTabController.of(context);
                return ListenableBuilder(
                  listenable: DefaultTabController.of(context),
                  builder: (context, child) {
                    if(tabController.index == 0){
                      return SizedBox.shrink();
                    }
                    var label = "Save Attendance" ;
                    if (tabController.index == 1) {
                      label = "Save Attendance";
                    }
                    else if (tabController.index == 2) {
                      label = "Save Homework";
                    }
                    else if (tabController.index == 3) {
                      label = "Save Attitude";
                    }
                    else if (tabController.index == 4) {
                      label = "Save Exam";
                    }
                    return Container(
                      width:double.infinity ,
                      height: 69.h,
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 16.w , vertical: 12.h),
                      child:SizedBox(
                        width:  double.infinity,
                        child: MaterialButton(onPressed: () {},
                          color: themeColor!.primaryColour,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: Text( label, style: TextStyle(color: Colors.white , fontSize: 14.sp),),),
                      ),
                    );
                  },
                );
              }
            );
  }
  Container DetailGroupAppBar(TutorDeskColours? themeColor) {
    return Container(
          height: 125.h,
          width: double.infinity,
          color: Colors.white,
          child:Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Grade 1",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold),),
                SizedBox(height: 7.h,),
                Row(
                  children: [
                    Container(
                      height: 25.h,
                      width: 49.w,
                      decoration: BoxDecoration(
                          color: themeColor?.primaryOffWhite,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: themeColor!.textGrey.withOpacity(0.3))
                      ),
                      child: Center(child: Text("Mon",style: TextStyle(fontSize: 12.sp,color: themeColor!.textGrey),)),
                    ) ,
                    SizedBox(width: 7.w,),
                    Container(
                      height: 25.h,
                      width: 49.w,
                      decoration: BoxDecoration(
                          color: themeColor?.primaryOffWhite,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: themeColor!.textGrey.withOpacity(0.3))
                      ),
                      child: Center(child: Text("Wed",style: TextStyle(fontSize: 12.sp,color: themeColor!.textGrey),)),
                    ) ,
                    SizedBox(width: 7.w,),

                    Container(
                      height: 23.h,
                      width: 84.w,
                      padding: EdgeInsets.symmetric(horizontal: 8.w , vertical: 4.h),
                      decoration: BoxDecoration(
                          color: themeColor?.primaryLightGreen,
                          borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.access_time_outlined, color: themeColor.primaryColour,size: 12,),
                          SizedBox(width: 4.w,),
                          Text("4:00 PM",style: TextStyle(fontSize: 12.sp,color: themeColor.primaryColour , fontWeight: FontWeight.bold),),
                        ],
                      ),
                    ) ,
                  ],
                ) ,
                SizedBox(height: 14.h,),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w , vertical: 10.h),
                  height: 35.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: themeColor?.primaryOffWhite,
                      borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.group , color: themeColor?.textGrey,size: 14,),
                      SizedBox(width: 4.w,),
                      Text("5 Students",style: TextStyle(fontSize: 12.sp,color: themeColor?.primaryBlack),),
                      SizedBox(width: 9.w,),
                      Icon(Icons.calendar_today_outlined, color: themeColor?.textGrey,size: 14,),
                      SizedBox(width: 4.w,),
                      Text("2 Sessions/Week ",style: TextStyle(fontSize: 12.sp,color: themeColor?.primaryBlack),),
                      SizedBox(width: 9.w,),
                      Icon(Icons.money_sharp, color: themeColor?.textGrey,size: 14,),
                      SizedBox(width: 4.w,),
                      Text("50 EGP/student",style: TextStyle(fontSize: 12.sp,color: themeColor?.primaryBlack),),
                    ],
                  ),
                ) ,

              ],),
          ),
        );
  }
}
