import '../database.dart';

class PingTable extends SupabaseTable<PingRow> {
  @override
  String get tableName => 'ping';

  @override
  PingRow createRow(Map<String, dynamic> data) => PingRow(data);
}

class PingRow extends SupabaseDataRow {
  PingRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PingTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);
}
