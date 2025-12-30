import '../database.dart';

class ChatUserTable extends SupabaseTable<ChatUserRow> {
  @override
  String get tableName => 'chatUser';

  @override
  ChatUserRow createRow(Map<String, dynamic> data) => ChatUserRow(data);
}

class ChatUserRow extends SupabaseDataRow {
  ChatUserRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChatUserTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get chat => getField<int>('chat');
  set chat(int? value) => setField<int>('chat', value);

  bool? get isNotifications => getField<bool>('isNotifications');
  set isNotifications(bool? value) => setField<bool>('isNotifications', value);

  bool? get isSupport => getField<bool>('isSupport');
  set isSupport(bool? value) => setField<bool>('isSupport', value);
}
