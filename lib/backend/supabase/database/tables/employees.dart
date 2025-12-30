import '../database.dart';

class EmployeesTable extends SupabaseTable<EmployeesRow> {
  @override
  String get tableName => 'employees';

  @override
  EmployeesRow createRow(Map<String, dynamic> data) => EmployeesRow(data);
}

class EmployeesRow extends SupabaseDataRow {
  EmployeesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmployeesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  bool? get isTrainer => getField<bool>('isTrainer');
  set isTrainer(bool? value) => setField<bool>('isTrainer', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get username => getField<String>('username');
  set username(String? value) => setField<String>('username', value);

  String? get photoUrl => getField<String>('photoUrl');
  set photoUrl(String? value) => setField<String>('photoUrl', value);
}
