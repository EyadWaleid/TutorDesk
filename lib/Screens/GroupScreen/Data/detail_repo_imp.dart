import 'package:tutordesk/Core/database/tables/ClassTable.dart';

import '../../../Core/database/DAO/classDAO.dart';
import 'detail_repo.dart';

class DetailRepoImp implements DetailRepo {
  final StudyGroupsDao _studyGroupsDao;
  DetailRepoImp({required this._studyGroupsDao});
  @override
  Stream<List<GroupWithDays>> getAllGroups() {
  return  _studyGroupsDao.watchAllGroups();
  }

}