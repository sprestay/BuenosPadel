import '../database.dart';

class ChatsTable extends SupabaseTable<ChatsRow> {
  @override
  String get tableName => 'chats';

  @override
  ChatsRow createRow(Map<String, dynamic> data) => ChatsRow(data);
}

class ChatsRow extends SupabaseDataRow {
  ChatsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChatsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get isClub => getField<int>('isClub');
  set isClub(int? value) => setField<int>('isClub', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get isGame => getField<int>('isGame');
  set isGame(int? value) => setField<int>('isGame', value);

  int? get field1User => getField<int>('1User');
  set field1User(int? value) => setField<int>('1User', value);

  int? get field2User => getField<int>('2User');
  set field2User(int? value) => setField<int>('2User', value);

  DateTime? get lastUpdate => getField<DateTime>('last_update');
  set lastUpdate(DateTime? value) => setField<DateTime>('last_update', value);

  bool? get isStarted => getField<bool>('isStarted');
  set isStarted(bool? value) => setField<bool>('isStarted', value);

  bool? get isSupport => getField<bool>('isSupport');
  set isSupport(bool? value) => setField<bool>('isSupport', value);
}
