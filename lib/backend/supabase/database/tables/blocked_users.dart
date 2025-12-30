import '../database.dart';

class BlockedUsersTable extends SupabaseTable<BlockedUsersRow> {
  @override
  String get tableName => 'blockedUsers';

  @override
  BlockedUsersRow createRow(Map<String, dynamic> data) => BlockedUsersRow(data);
}

class BlockedUsersRow extends SupabaseDataRow {
  BlockedUsersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BlockedUsersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get byWhom => getField<int>('byWhom');
  set byWhom(int? value) => setField<int>('byWhom', value);

  int? get blocked => getField<int>('blocked');
  set blocked(int? value) => setField<int>('blocked', value);
}
