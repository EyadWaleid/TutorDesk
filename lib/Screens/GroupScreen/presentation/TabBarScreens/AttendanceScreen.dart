import 'package:flutter/material.dart';

import '../../../../Core/Style/coloursExtention.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return  Scaffold(
      backgroundColor: themeColor?.primaryOffWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 50,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 9 ),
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
                      color: themeColor.primaryOffWhite,
                      borderRadius: BorderRadius.circular(18),
                    ),
                  child: Icon(Icons.arrow_forward_ios_sharp,color: themeColor.primaryBlack,size: 18,),),
                )    ,
        
                  ],
                ),
              ) ,
              AttendanceSummary(present: 4, late: 0, absent: 0)
        
            ],
          ),
        ),
      ),
    ) ;
  }
}
class AttendanceSummary extends StatelessWidget {
  const AttendanceSummary({
    super.key,
    required this.present,
    required this.late,
    required this.absent,
  });

  final int present;
  final int late;
  final int absent;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: StatCard(
              count: present,
              label: 'Present',
              icon: Icons.check_rounded,
              iconColor: const Color(0xFF0F766E),
              iconBackground: const Color(0xFFE3F1F1),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatCard(
              count: late,
              label: 'Late',
              icon: Icons.access_time_rounded,
              iconColor: const Color(0xFFE8730C),
              iconBackground: const Color(0xFFFFF0DC),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatCard(
              count: absent,
              label: 'Absent',
              icon: Icons.close_rounded,
              iconColor: const Color(0xFFFF1F57),
              iconBackground: const Color(0xFFFFE3E8),
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.count,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
  });

  final int count;
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9E7E4)),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                    color: Color(0xFF6B6963),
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
