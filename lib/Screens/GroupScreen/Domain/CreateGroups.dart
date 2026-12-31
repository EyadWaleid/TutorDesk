import 'package:tutordesk/Core/database/DAO/classDAO.dart';
import 'package:tutordesk/Screens/GroupScreen/Data/detail_repo.dart';
import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';

import '../../HomeScreen/data/Models/mappers.dart';

class CreateGroups {
DetailRepo _detailRepo;
CreateGroups({required this._detailRepo });
void createNewGroup(Sessions sessions){
  _detailRepo.insertGroup(groupWithDay: sessions.toGroupWithDays());
}}