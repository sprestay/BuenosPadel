import '../database.dart';

class TournamentsTable extends SupabaseTable<TournamentsRow> {
  @override
  String get tableName => 'tournaments';

  @override
  TournamentsRow createRow(Map<String, dynamic> data) => TournamentsRow(data);
}

class TournamentsRow extends SupabaseDataRow {
  TournamentsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TournamentsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get playersQuantity => getField<int>('playersQuantity');
  set playersQuantity(int? value) => setField<int>('playersQuantity', value);

  int? get minimalLevel => getField<int>('minimalLevel');
  set minimalLevel(int? value) => setField<int>('minimalLevel', value);

  DateTime? get datetime => getField<DateTime>('datetime');
  set datetime(DateTime? value) => setField<DateTime>('datetime', value);

  double? get prize => getField<double>('prize');
  set prize(double? value) => setField<double>('prize', value);

  String? get desk => getField<String>('desk');
  set desk(String? value) => setField<String>('desk', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);

  bool? get isStarted => getField<bool>('isStarted');
  set isStarted(bool? value) => setField<bool>('isStarted', value);

  bool? get isEnded => getField<bool>('isEnded');
  set isEnded(bool? value) => setField<bool>('isEnded', value);

  int? get firstPlace => getField<int>('firstPlace');
  set firstPlace(int? value) => setField<int>('firstPlace', value);

  int? get secondPlace => getField<int>('secondPlace');
  set secondPlace(int? value) => setField<int>('secondPlace', value);

  int? get thirdPlace => getField<int>('thirdPlace');
  set thirdPlace(int? value) => setField<int>('thirdPlace', value);
}
