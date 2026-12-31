import 'package:tutordesk/Screens/GroupScreen/Data/detail_repo.dart';
import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';
import 'package:tutordesk/Screens/HomeScreen/data/Models/mappers.dart';

class GetAllGroups{
 DetailRepo _detailRepo ;
 GetAllGroups({required this._detailRepo});
 Stream <List<Sessions>> getGroups(){
   return  _detailRepo.getAllGroups().map((event) => event.map((e) => e.toSessions(),).toList(),) ;
 }
}