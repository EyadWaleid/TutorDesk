part of 'detail_cubit.dart';

@immutable
sealed class DetailState {}

final class DetailInitial extends DetailState {}
final class GroupsLoaded extends DetailState{
 var groups ;
 GroupsLoaded({required this.groups});
}
final class GroupsLoading extends DetailState{}
final class GroupsFailedToLoad extends DetailState {
  String errorMessage ;
  GroupsFailedToLoad({required this.errorMessage});
}
final class GroupsAreEmpty extends DetailState {}
final class GroupsCreated extends DetailState{
  GroupsCreated();
}
final class GroupsCreatingLoading extends DetailState{}
final class GroupsCreatingFailToCreat extends DetailState {
  String errorMessage ;
  GroupsCreatingFailToCreat({required this.errorMessage});
}
