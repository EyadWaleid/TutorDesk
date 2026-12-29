import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';
import '../../../../Core/database/DAO/StudentDAO.dart';
import '../../../../Core/database/DAO/classDAO.dart';
import 'HomeRepo.dart';

class HomeRepoImp implements HomeRepo{
  StudyGroupsDao _studyGroupsDao ;
  StudentDao _studentDao;
  HomeRepoImp({required this._studyGroupsDao , required this._studentDao});
  @override
  Stream<List<GroupWithDays>> getUpcomingSessions() => _studyGroupsDao.watchGroupsForDay(DateTime.now().day);
  @override
  Stream<int> getNumberOfGroups() =>_studyGroupsDao.watchAllGroups().map((event) {
   return event.length;
  },);
  @override
  Stream<int> getNumberOfSessions() => _studyGroupsDao.watchGroupsForDay(DateTime.now().day).map((event) => event.length,);
  @override
  Stream<int> getNumberOfStudents() => _studentDao.watchStudents().map((event) => event.length,);
  @override
  Stream<int> getNumberOfClasses() => getNumberOfClassesMockUp();
  // Stream<List<Sessions>> getUpcomingSessionsMockUp() {
  //   return Stream.value([
  //     Sessions(
  //       id: 1,
  //       name: "Mathematics - Grade Primary 5",
  //       salaryPerStudent: 150,
  //       startTime: "10:00 AM",
  //       date: "10/5/2025",
  //       whatsAppGroup: "https://chat.whatsapp.com/sampleLink1",
  //     ),
  //     Sessions(
  //       id: 2,
  //       name: "Science - Grade Primary 6",
  //       salaryPerStudent: 180,
  //       startTime: "11:00 AM",
  //       date: "10/5/2025",
  //       whatsAppGroup: "https://chat.whatsapp.com/sampleLink2",
  //     ),
  //     Sessions(
  //       id: 3,
  //       name: "English - Grade Primary 3",
  //       salaryPerStudent: 120,
  //       startTime: 1,
  //       date: 5,
  //       whatsAppGroup: "https://chat.whatsapp.com/sampleLink3",
  //     ),
  //   ]);
  // }
  Stream<int> getNumberOfSessionsMockUp() {
    return Stream.value(10);
  }
  Stream<int> getNumberOfClassesMockUp() {
    return Stream.value(10);
  }
  Stream<int> getNumberOfStudentsMockUp() {
    return Stream.value(50);
  }
  Stream<int> getNumberOfGroupsMockUp() {
    return Stream.value(10);
  }
}
