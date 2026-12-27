import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../Core/Widgets/Skeleton.dart';

class HeaderUiShimmer extends StatelessWidget {
  final Color? primaryColor;

  const HeaderUiShimmer({
    super.key,
    this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    // Dynamically handle theme fallback or use provided primary colour
    final baseContainerColor = primaryColor ?? Theme.of(context).primaryColor;

    return Container(
      color: baseContainerColor,
      height: 200.45.h,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Shimmer.fromColors(
          // Soft white highlights look best on dark/colored background cards
          baseColor: Colors.white.withOpacity(0.25),
          highlightColor: Colors.white.withOpacity(0.55),
          period: const Duration(milliseconds: 1200),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Skeleton for DateTime Text
              Skeleton(
                height: 14.sp,
                width: 140.w,
                borderRadius: 4.r,
              ),

              SizedBox(height: 6.h),

              // Skeleton for "Good afternoon, Abdullah 👋"
              Skeleton(
                height: 20.sp,
                width: 220.w,
                borderRadius: 4.r,
              ),

              SizedBox(height: 12.h),

              // Skeleton for TeacherDetails Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  3,
                      (index) => Column(
                    children: [
                      // Placeholder for Icon + Count
                      Skeleton(
                        height: 36.r,
                        width: 36.r,
                        borderRadius: 18.r, // Circular icon placeholder
                      ),
                      SizedBox(height: 6.h),
                      // Placeholder for Label Title ("Students", "Sessions", etc.)
                      Skeleton(
                        height: 12.sp,
                        width: 50.w,
                        borderRadius: 4.r,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}