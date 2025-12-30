import '../database.dart';

class RequestAnswerTable extends SupabaseTable<RequestAnswerRow> {
  @override
  String get tableName => 'requestAnswer';

  @override
  RequestAnswerRow createRow(Map<String, dynamic> data) =>
      RequestAnswerRow(data);
}

class RequestAnswerRow extends SupabaseDataRow {
  RequestAnswerRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RequestAnswerTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  bool? get isAccept => getField<bool>('isAccept');
  set isAccept(bool? value) => setField<bool>('isAccept', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get game => getField<int>('game');
  set game(int? value) => setField<int>('game', value);

  bool get isReaded => getField<bool>('isReaded')!;
  set isReaded(bool value) => setField<bool>('isReaded', value);
}
