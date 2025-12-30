import '../database.dart';

class GamesTable extends SupabaseTable<GamesRow> {
  @override
  String get tableName => 'games';

  @override
  GamesRow createRow(Map<String, dynamic> data) => GamesRow(data);
}

class GamesRow extends SupabaseDataRow {
  GamesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GamesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  bool? get isPublic => getField<bool>('isPublic');
  set isPublic(bool? value) => setField<bool>('isPublic', value);

  String? get level => getField<String>('level');
  set level(String? value) => setField<String>('level', value);

  DateTime? get date => getField<DateTime>('date');
  set date(DateTime? value) => setField<DateTime>('date', value);

  PostgresTime? get time => getField<PostgresTime>('time');
  set time(PostgresTime? value) => setField<PostgresTime>('time', value);

  int? get creator => getField<int>('creator');
  set creator(int? value) => setField<int>('creator', value);

  bool? get isEnded => getField<bool>('isEnded');
  set isEnded(bool? value) => setField<bool>('isEnded', value);

  String? get score => getField<String>('score');
  set score(String? value) => setField<String>('score', value);

  int? get court => getField<int>('court');
  set court(int? value) => setField<int>('court', value);

  bool? get isTraining => getField<bool>('isTraining');
  set isTraining(bool? value) => setField<bool>('isTraining', value);

  int? get courtNumber => getField<int>('courtNumber');
  set courtNumber(int? value) => setField<int>('courtNumber', value);

  bool? get isSplitPrice => getField<bool>('isSplitPrice');
  set isSplitPrice(bool? value) => setField<bool>('isSplitPrice', value);

  String? get levelDigitals => getField<String>('levelDigitals');
  set levelDigitals(String? value) => setField<String>('levelDigitals', value);

  String? get code => getField<String>('code');
  set code(String? value) => setField<String>('code', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  bool? get isCanceled => getField<bool>('isCanceled');
  set isCanceled(bool? value) => setField<bool>('isCanceled', value);

  bool? get isStarted => getField<bool>('isStarted');
  set isStarted(bool? value) => setField<bool>('isStarted', value);

  DateTime? get dateTimeStart => getField<DateTime>('dateTimeStart');
  set dateTimeStart(DateTime? value) =>
      setField<DateTime>('dateTimeStart', value);

  DateTime? get dateTimeEnd => getField<DateTime>('dateTimeEnd');
  set dateTimeEnd(DateTime? value) => setField<DateTime>('dateTimeEnd', value);

  int? get isTrainer => getField<int>('isTrainer');
  set isTrainer(int? value) => setField<int>('isTrainer', value);

  int? get isStudent => getField<int>('isStudent');
  set isStudent(int? value) => setField<int>('isStudent', value);
}
