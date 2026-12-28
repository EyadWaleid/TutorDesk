import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';
import '../../../../Core/database/DAO/classDAO.dart';
import 'HomeRepo.dart';

class HomeRepoImp implements HomeRepo{
  StudyGroupsDao _studyGroupsDao ;
  HomeRepoImp({required this._studyGroupsDao});
  @override
  @override
  Stream<List<Sessions>> getUpcomingSessions() => getUpcomingSessionsMockUp();

  @override
  Stream<int> getNumberOfGroups() => getNumberOfGroupsMockUp();

  @override
  Stream<int> getNumberOfSessions() => getNumberOfSessionsMockUp();

  @override
  Stream<int> getNumberOfStudents() => getNumberOfStudentsMockUp();

  @override
  Stream<int> getNumberOfClasses() => getNumberOfClassesMockUp();
  Stream<List<Sessions>> getUpcomingSessionsMockUp() {
    return Stream.value([
      Sessions(
        id: 1,
        name: "Mathematics - Grade Primary 5",
        salaryPerStudent: 150,
        // startTime: "10:00 AM",
        // date: "10/5/2025",
        whatsAppGroup: "https://chat.whatsapp.com/sampleLink1",
      ),
      Sessions(
        id: 2,
        name: "Science - Grade Primary 6",
        salaryPerStudent: 180,
        // startTime: "11:00 AM",
        // date: "10/5/2025",
        whatsAppGroup: "https://chat.whatsapp.com/sampleLink2",
      ),
      Sessions(
        id: 3,
        name: "English - Grade Primary 3",
        salaryPerStudent: 120,
        // startTime: "12:00 PM",
        // date: "10/5/2025",
        whatsAppGroup: "https://chat.whatsapp.com/sampleLink3",
      ),
    ]);
  }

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
