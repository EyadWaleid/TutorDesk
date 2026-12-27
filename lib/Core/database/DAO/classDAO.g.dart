// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classDAO.dart';

// ignore_for_file: type=lint
mixin _$StudyGroupsDaoMixin on DatabaseAccessor<AppDatabase> {
  $ClassTableTable get classTable => attachedDatabase.classTable;
  $GroupDaysTable get groupDays => attachedDatabase.groupDays;
  StudyGroupsDaoManager get managers => StudyGroupsDaoManager(this);
}

class StudyGroupsDaoManager {
  final _$StudyGroupsDaoMixin _db;
  StudyGroupsDaoManager(this._db);
  $$ClassTableTableTableManager get classTable =>
      $$ClassTableTableTableManager(_db.attachedDatabase, _db.classTable);
  $$GroupDaysTableTableManager get groupDays =>
      $$GroupDaysTableTableManager(_db.attachedDatabase, _db.groupDays);
}
