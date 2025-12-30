import '../database.dart';

class ScansTable extends SupabaseTable<ScansRow> {
  @override
  String get tableName => 'scans';

  @override
  ScansRow createRow(Map<String, dynamic> data) => ScansRow(data);
}

class ScansRow extends SupabaseDataRow {
  ScansRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ScansTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get byWhom => getField<int>('byWhom');
  set byWhom(int? value) => setField<int>('byWhom', value);

  int? get purchase => getField<int>('purchase');
  set purchase(int? value) => setField<int>('purchase', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  String? get userName => getField<String>('userName');
  set userName(String? value) => setField<String>('userName', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  String? get code => getField<String>('code');
  set code(String? value) => setField<String>('code', value);

  int? get abonementRents => getField<int>('abonementRents');
  set abonementRents(int? value) => setField<int>('abonementRents', value);

  int? get abonementTrainings => getField<int>('abonementTrainings');
  set abonementTrainings(int? value) =>
      setField<int>('abonementTrainings', value);

  bool? get isTrainingAbonement => getField<bool>('isTrainingAbonement');
  set isTrainingAbonement(bool? value) =>
      setField<bool>('isTrainingAbonement', value);
}
