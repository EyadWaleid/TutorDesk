abstract class DetailGroupRepo {
  Future<void> getGroupDetail(String classId);
  Future<void> getStudentList(String classId);
  Future<void> getExamList(String classId);
  Future<void> getAttendanceList(String classId);
  Future<void> getAssignmentList(String classId);
  Future<void> getAttitudeList(String classId);
}