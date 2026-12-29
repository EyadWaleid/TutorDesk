import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';

import '../../../../Core/database/DAO/classDAO.dart';

abstract class HomeRepo {
  Stream<List<GroupWithDays>> getUpcomingSessions();
  Stream <int> getNumberOfStudents() ;
  Stream<int> getNumberOfSessions() ;
  Stream<int> getNumberOfGroups() ;
  Stream<int> getNumberOfClasses();
}
