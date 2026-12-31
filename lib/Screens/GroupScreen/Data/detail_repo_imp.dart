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
  @override
  void insertGroup({required GroupWithDays groupWithDay}){
    var groupData = groupWithDay.group ;
    var dayData = groupWithDay.days;
    _studyGroupsDao.createGroup(name: groupData.name , salaryPerStudent: groupData.salaryPerStudent, whatsAppGroup: groupData.whatsAppGroup, days:{
      dayData[0].weekday : dayData[0].startMinute
    });

  }

}