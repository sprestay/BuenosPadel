import '../database.dart';

class UnreadMessagesTable extends SupabaseTable<UnreadMessagesRow> {
  @override
  String get tableName => 'unreadMessages';

  @override
  UnreadMessagesRow createRow(Map<String, dynamic> data) =>
      UnreadMessagesRow(data);
}

class UnreadMessagesRow extends SupabaseDataRow {
  UnreadMessagesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UnreadMessagesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get message => getField<int>('message');
  set message(int? value) => setField<int>('message', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get chat => getField<int>('chat');
  set chat(int? value) => setField<int>('chat', value);
}
