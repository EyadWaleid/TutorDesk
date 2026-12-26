import 'package:flutter/material.dart';

import '../../../../Core/Style/coloursExtention.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class GroupCalender extends StatelessWidget {
  const GroupCalender({
    super.key,
    required this.themeColor,
  });

  final TutorDeskColours? themeColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65.h,
      width: double.infinity,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: themeColor?.primaryBlack.withOpacity(0.1) ?? Colors.grey,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: themeColor?.primaryOffWhite,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(Icons.arrow_back_ios_sharp, color: themeColor?.primaryBlack , size: 18,),

            ),
          ),
          Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Wed 26 Agu 2023",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
              Text("08:00 PM",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400 , color: themeColor!.textGrey),),
            ],
          ),
          Spacer(),
          GestureDetector(
            onTap: () {},
            child: Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: themeColor?.primaryOffWhite,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(Icons.arrow_forward_ios_sharp,color: themeColor?.primaryBlack,size: 18,),),
          )    ,

        ],
      ),
    );
  }
}
