import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import '../../../../../Core/Widgets/MainTextFormField.dart';
class AddStudentView extends StatelessWidget {
  const AddStudentView({super.key});

  @override
  Widget build(BuildContext context) {
    var studentNameController = TextEditingController();
    var parentPhoneController = TextEditingController();
    var parentNameController = TextEditingController();
    var studentPhoneController = TextEditingController();
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return  Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text(
                        "Add Student to Grade 1",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: themeColor?.primaryBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.close, size: 16, color: themeColor?.textGrey),
                    ],
                  ),
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  width: double.infinity,
                  child: Divider(
                    color: themeColor?.primaryBlack.withOpacity(0.2),
                    height: 0.5.h,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Student Name",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: themeColor?.primaryBlack,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      MainTextFormFiled(
                        themeColors: themeColor,
                        hintText: "Enter student name", controller: studentNameController,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "Student Phone Number",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: themeColor?.primaryBlack,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      MainTextFormFiled(
                        themeColors: themeColor,
                        hintText: "Enter student phone number", controller: studentPhoneController,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "Parent Name",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: themeColor?.primaryBlack,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      MainTextFormFiled(themeColors: themeColor, hintText: "Enter parent name", controller: parentNameController),
                      SizedBox(height: 12.h),
                      Text(
                        "Parent PhoneNumber",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: themeColor?.primaryBlack,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      MainTextFormFiled(
                        themeColors: themeColor,
                        hintText: "Enter parent phone number", controller: parentPhoneController,
                      ),
                      SizedBox(height: 40.h),
                      SizedBox(
                        width: double.infinity,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: MaterialButton(
                                height: 42.5.h,
                                onPressed: () {},
                                color: themeColor?.primaryColour,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Text(
                                  "Save",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              flex: 1,
                              child: MaterialButton(
                                onPressed: () {},
                                height: 42.5.h,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                  side: BorderSide(
                                    color: themeColor!.primaryBlack.withOpacity(0.2),
                                  ),
                                ),
                                color: Colors.white,
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: themeColor?.primaryBlack,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
