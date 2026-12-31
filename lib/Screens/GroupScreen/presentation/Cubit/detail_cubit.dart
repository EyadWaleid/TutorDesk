import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tutordesk/Screens/GroupScreen/Domain/CreateGroups.dart';
import 'package:tutordesk/Screens/HomeScreen/data/Models/Sessions.dart';
import '../../Domain/GetAllGroups.dart';
part 'detail_state.dart';
class DetailCubit extends Cubit<DetailState> {
 GetAllGroups _getAllGroups ;
 CreateGroups _createGroups ;
 DetailCubit({required this._getAllGroups , required this._createGroups}) : super(DetailInitial());
 StreamSubscription ? _getGroupsSub ;
 void watchGroups(){
  _getGroupsSub?.cancel();
   _getGroupsSub = _getAllGroups.getGroups().listen(
           (groups) {
            if(groups.isEmpty){
             emit(GroupsAreEmpty());
            } else {
             emit(GroupsLoaded(groups: groups));
            }
           } ,
       onError:(error) => emit(GroupsFailedToLoad(errorMessage: "There is an error ${error.toString()}")), );

 }
 void createGroups(Sessions sessions){
   emit(GroupsCreatingLoading());
 try {
   _createGroups.createNewGroup(sessions);
   emit(GroupsCreated());
 } catch (e){
   emit(GroupsCreatingFailToCreat(errorMessage: "error in creating the Group ${e.toString()}"));
 }

 }

 @override
  Future<void> close() {
    // TODO: implement close
  _getGroupsSub?.cancel();
    return super.close();
  }

 }