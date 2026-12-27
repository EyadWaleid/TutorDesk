import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Style/coloursExtention.dart';
import '../../Model/Student.dart';
import 'StudentScoreRow.dart';

class AddExamScoresView extends StatefulWidget {
  @override
  State<AddExamScoresView> createState() => _AddExamScoresViewState();
}

class _AddExamScoresViewState extends State<AddExamScoresView> {
  final _examName = TextEditingController();

  final _maxScoreCtrl = TextEditingController(text: '100');

  final List<Student> _students = [
    Student(name: 'Ahmed Al-Rashidi', phone: '+966501234567', color: const Color(0xFF0D9488)),
    Student(name: 'Fatima Al-Zahra', phone: '+966509876543', color: const Color(0xFF6C63FF)),
    Student(name: 'Mohammed Al-Otaibi', phone: '+966503456789', color: const Color(0xFF10B981)),
    Student(name: 'Sara Al-Ghamdi', phone: '+966505678901', color: const Color(0xFFFF9800)),
  ];

  final Map<Student, int?> _scores = {};
   // null or missing = not graded
  int get _maxScore => int.tryParse(_maxScoreCtrl.text) ?? 0;

  bool _isInvalid(Student s) {
    final score = _scores[s];
    return score != null && score > _maxScore;
  }

  bool get _canSave =>
      _examName.text.trim().isNotEmpty &&
          _maxScore > 0 &&
          !_students.any(_isInvalid);

  void _save() {
    // later: send this to your Cubit / API
    final result = {
      for (final s in _students) s.phone: _scores[s],
    };
    debugPrint('${_examName.text.trim()} (/$_maxScore): $result');
  }

  @override
  void dispose() {
    _examName.dispose();
    _maxScoreCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>()!;
    return Container(
      color: themeColor.backgroundColour ,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Add Exam Scores",style: TextStyle(fontSize: 20.sp , color:themeColor?.primaryBlack , fontWeight:  FontWeight.bold),),
            SizedBox(height: 16.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _labeled(
                    'Exam Name',
                    TextField(
                      controller: _examName,
                      onChanged: (_) => setState(() {}),
                      decoration: _fieldDecoration(themeColor, hint: 'e.g. Chapter 3 Quiz'),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  flex: 2,
                  child: _labeled(
                    'Max Score',
                    TextField(
                      controller: _maxScoreCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) => setState(() {}),
                      decoration: _fieldDecoration(
                        themeColor,
                        prefix: Icon(Icons.track_changes, size: 18.sp, color: themeColor.textGrey),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.separated(
                itemCount: _students.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final student = _students[index];
                  return StudentScoreRow(
                    student: student,
                    maxScore: _maxScore,
                    invalid: _isInvalid(student),
                    onChanged: (score) => setState(() => _scores[student] = score),
                  );
                },
              ),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              child: MaterialButton(
                onPressed: _canSave ? _save : null,
                color: themeColor.primaryColour,
                disabledColor: themeColor.primaryColour.withOpacity(0.4),
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check, size: 18.sp, color: Colors.white),
                    SizedBox(width: 8.w),
                    Text(
                      'Save Scores',
                      style: TextStyle(color: Colors.white, fontSize: 14.sp, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _labeled(String label, Widget field) {
    final themeColor = Theme.of(context).extension<TutorDeskColours>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12.sp, color: themeColor.textGrey, fontWeight: FontWeight.w500)),
        SizedBox(height: 6.h),
        field,
      ],
    );
  }

  InputDecoration _fieldDecoration(TutorDeskColours themeColor, {String? hint, Widget? prefix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: themeColor.textGrey, fontSize: 14.sp),
      prefixIcon: prefix,
      filled: true,
      fillColor: themeColor.primaryBlack.withOpacity(0.06),
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide.none,
      ),
    );
  }
}