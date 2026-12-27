import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tutordesk/Screens/GroupScreen/presentation/TabBarScreens/ExamTab/AddExamScoresView.dart';
import '../../../../../Core/Style/coloursExtention.dart';
import '../../../../../generated/assets.dart';
class ExamTab extends StatelessWidget {
  const ExamTab({super.key});

  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return Scaffold(
      backgroundColor: themeColor?.primaryOffWhite,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.3,
            padding: EdgeInsets.all(20),
            decoration:  BoxDecoration(
              color:Colors.white,
              borderRadius: BorderRadius.circular(16.r)
            ),
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.core.assets.images.examIcon.svg(width: 80.w,height: 80.h,color: themeColor?.primaryColour),
                SizedBox(height: 12.h,),
                Text("No exam for this session " , style: TextStyle(color: themeColor?.textGrey , fontSize: 14.sp),),
                SizedBox(height: 12.h,),
                SizedBox(
                  width: double.infinity,
                    child: MaterialButton(
                      onPressed: () =>  showModalBottomSheet(context:context , builder: (context) =>  AddExamScoresView(),
                        isScrollControlled: true, // allows a tall sheet
                        useSafeArea: true,        // stays clear of the status bar
                        showDragHandle: true,     // the small grey bar on top
                        backgroundColor: Colors.white,) ,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),color: themeColor?.primaryColour,child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text("Create new exam",style: TextStyle(fontSize: 12.sp , color:Colors.white),),
                    ),))
              ],
            ) ,
          ),
        ),
      ),
    ) ;
  }
}
