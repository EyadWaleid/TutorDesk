part of 'detail_cubit.dart';

@immutable
sealed class DetailState {}

final class DetailInitial extends DetailState {}
final class GroupsLoaded extends DetailState{
 var allGroups ;
 GroupsLoaded({required this.allGroups});
}
final class GroupsLoading extends DetailState{}
final class GroupsFailedToLoad extends DetailState {
  String errorMessage ;
  GroupsFailedToLoad({required this.errorMessage});
}

