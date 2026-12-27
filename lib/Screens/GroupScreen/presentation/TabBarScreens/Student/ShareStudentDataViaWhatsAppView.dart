import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tutordesk/Core/Widgets/MainTextFormField.dart';
import '../../../../../Core/Style/coloursExtention.dart';
import '../../../../../Core/Widgets/SelectedChip.dart';
import '../../../../../generated/assets.dart';
import 'SendOptionCard.dart';

enum SendTarget {
  student,
  parent,
  other
}
enum ShareItem {
  attendance,
  homework,
  attitude,
  lastExam
}
class ShareStudentDataViaWhatsAppView extends StatefulWidget {
  ShareStudentDataViaWhatsAppView({super.key});
  @override
  State<ShareStudentDataViaWhatsAppView> createState() =>
      _ShareStudentDataViaWhatsAppViewState();
}
class _ShareStudentDataViaWhatsAppViewState
    extends State<ShareStudentDataViaWhatsAppView> {
  SendTarget _target = SendTarget.parent;
  Set<ShareItem> selectedItem = {};
  String report = "hello everybody, this is Ahmed’s attendance report for the month of March. He has attended 20 out of 22 classes, which is a great improvement from last month. Keep up the good work!";
  late final  studentPerview = TextEditingController(text:report );
  bool isEditing = false ;
  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Share Ahmed’s details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
            SizedBox(height: 14.h),
            Text("Send to ", style: TextStyle(fontSize: 12,
                color: themeColor?.textGrey,
                fontWeight: FontWeight.w500),),
            ChooseContact(themeColor),
            Text("Include", style: TextStyle(fontSize: 12,
                color: themeColor?.textGrey,
                fontWeight: FontWeight.w500),),
            SizedBox(height: 10.h,),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                for (final item in ShareItem.values)
                  SelectChip(
                    label: item.name,
                    selected: selectedItem.contains(item),
                    onTap: () {
                      setState(() {
                        if (selectedItem.contains(item)) {
                          selectedItem.remove(item);
                        } else {
                          selectedItem.add(item);
                        }
                      });
                    },
                  ),
              ],
            ),
            SizedBox(height: 16.h,),
            Text("Preview", style: TextStyle(fontSize: 12,
                color: themeColor?.textGrey,
                fontWeight: FontWeight.w500),),
            SizedBox(height: 10.h),
            Stack(
              children: [
                TextFormField(
                  maxLines: 5,
                  enabled: isEditing,
                  initialValue: report,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.fromLTRB(16.w,16.h, 16.w, 48.h),
                    filled: true,
                    fillColor: themeColor?.primaryOffWhite,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                PositionedDirectional(
                  end: 8.w,
                  bottom: 8.h,
                  child: IconButton(
                    onPressed: () => setState(() => isEditing = !isEditing),
                    icon: Icon(
                      isEditing ? Icons.check : Icons.edit_outlined,
                      size: 18.sp,
                      color: themeColor?.primaryColour,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h,),
            SizedBox(
              width: double.infinity,
              child: MaterialButton(onPressed: () {},
                color: Color(0xff1FA855),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16.r))),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Assets.core.assets.images.whatsApp.svg(
                          width: 15.w,
                          height: 15.h,
                          fit: BoxFit.contain
                      ),
                      SizedBox(width: 5.w,),
                      Text("Send via WhatsApp", style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600),)
                    ],),
                ),),
            )
          ],
        ),
      ),
    );
  }
  Column ChooseContact(TutorDeskColours? themeColor) {
    return Column(
      children: [
        SizedBox(height: 8.h),
        SendOptionCard(
          selected: _target == SendTarget.parent,
          onTap: () => setState(() => _target = SendTarget.parent),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Parent · Abdullah",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
                SizedBox(width: 12.w),
                Text("+01554132837", style: TextStyle(fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: themeColor?.textGrey),)
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
        SendOptionCard(
          selected: _target == SendTarget.student,
          onTap: () => setState(() => _target = SendTarget.student),
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Parent · Abdullah", style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500),),
                  SizedBox(width: 12.w),
                  Text("+01554132837", style: TextStyle(fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: themeColor?.textGrey),)
                ],
              )),
        ),
        SizedBox(height: 10.h),
        SendOptionCard(
          selected: _target == SendTarget.other,
          onTap: () => setState(() => _target = SendTarget.other),
          child: Row(
            children: [
              Icon(Icons.contacts_outlined, color: themeColor?.textGrey,),
              SizedBox(width: 5.w,),
              Text("Another contact...",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
            ],
          ),
        ),
        SizedBox(height: 14.h,),
      ],
    );
  }
}