import 'package:tutordesk/Core/database/tables/ClassTable.dart';

import '../../../Core/database/DAO/classDAO.dart';

abstract class  DetailRepo {
  Stream<List<GroupWithDays>> getAllGroups();
  void insertGroup({required GroupWithDays groupWithDay});
}