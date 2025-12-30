import '../database.dart';

class UsersTable extends SupabaseTable<UsersRow> {
  @override
  String get tableName => 'users';

  @override
  UsersRow createRow(Map<String, dynamic> data) => UsersRow(data);
}

class UsersRow extends SupabaseDataRow {
  UsersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get user => getField<String>('user');
  set user(String? value) => setField<String>('user', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  String? get firstName => getField<String>('first_name');
  set firstName(String? value) => setField<String>('first_name', value);

  int get telegramId => getField<int>('telegram_id')!;
  set telegramId(int value) => setField<int>('telegram_id', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  int? get commentsQuantity => getField<int>('commentsQuantity');
  set commentsQuantity(int? value) => setField<int>('commentsQuantity', value);

  int? get rating => getField<int>('rating');
  set rating(int? value) => setField<int>('rating', value);

  String? get level => getField<String>('level');
  set level(String? value) => setField<String>('level', value);

  String? get username => getField<String>('username');
  set username(String? value) => setField<String>('username', value);

  String? get lastName => getField<String>('last_name');
  set lastName(String? value) => setField<String>('last_name', value);

  String? get raw => getField<String>('raw');
  set raw(String? value) => setField<String>('raw', value);

  DateTime? get lastSeen => getField<DateTime>('last_seen');
  set lastSeen(DateTime? value) => setField<DateTime>('last_seen', value);

  bool get isGameRemindNotifications =>
      getField<bool>('isGameRemindNotifications')!;
  set isGameRemindNotifications(bool value) =>
      setField<bool>('isGameRemindNotifications', value);

  bool get isGameUpdatesNotifications =>
      getField<bool>('isGameUpdatesNotifications')!;
  set isGameUpdatesNotifications(bool value) =>
      setField<bool>('isGameUpdatesNotifications', value);

  bool get isInvitesNotifications => getField<bool>('isInvitesNotifications')!;
  set isInvitesNotifications(bool value) =>
      setField<bool>('isInvitesNotifications', value);

  bool get isScoreConfirmationNotifications =>
      getField<bool>('isScoreConfirmationNotifications')!;
  set isScoreConfirmationNotifications(bool value) =>
      setField<bool>('isScoreConfirmationNotifications', value);

  bool get isMessagesNotifications =>
      getField<bool>('isMessagesNotifications')!;
  set isMessagesNotifications(bool value) =>
      setField<bool>('isMessagesNotifications', value);

  bool get isClubNewsNotifications =>
      getField<bool>('isClubNewsNotifications')!;
  set isClubNewsNotifications(bool value) =>
      setField<bool>('isClubNewsNotifications', value);

  bool get isPaymentsNotifications =>
      getField<bool>('isPaymentsNotifications')!;
  set isPaymentsNotifications(bool value) =>
      setField<bool>('isPaymentsNotifications', value);

  bool get isBonusesAndDiscountsNotifications =>
      getField<bool>('isBonusesAndDiscountsNotifications')!;
  set isBonusesAndDiscountsNotifications(bool value) =>
      setField<bool>('isBonusesAndDiscountsNotifications', value);

  String? get desk => getField<String>('desk');
  set desk(String? value) => setField<String>('desk', value);

  String? get hand => getField<String>('hand');
  set hand(String? value) => setField<String>('hand', value);

  String? get position => getField<String>('position');
  set position(String? value) => setField<String>('position', value);

  int get xp => getField<int>('XP')!;
  set xp(int value) => setField<int>('XP', value);

  double? get balance => getField<double>('balance');
  set balance(double? value) => setField<double>('balance', value);

  double? get bonusBalance => getField<double>('bonusBalance');
  set bonusBalance(double? value) => setField<double>('bonusBalance', value);

  bool get isNewLvl => getField<bool>('isNewLvl')!;
  set isNewLvl(bool value) => setField<bool>('isNewLvl', value);

  int get xPtoNextLevel => getField<int>('XPtoNextLevel')!;
  set xPtoNextLevel(int value) => setField<int>('XPtoNextLevel', value);

  int? get isEmployee => getField<int>('isEmployee');
  set isEmployee(int? value) => setField<int>('isEmployee', value);

  DateTime? get isEmployeeDate => getField<DateTime>('isEmployeeDate');
  set isEmployeeDate(DateTime? value) =>
      setField<DateTime>('isEmployeeDate', value);

  int? get isTrainer => getField<int>('isTrainer');
  set isTrainer(int? value) => setField<int>('isTrainer', value);

  DateTime? get isTrainerDate => getField<DateTime>('isTrainerDate');
  set isTrainerDate(DateTime? value) =>
      setField<DateTime>('isTrainerDate', value);

  String? get isTrainerSchedule => getField<String>('isTrainerSchedule');
  set isTrainerSchedule(String? value) =>
      setField<String>('isTrainerSchedule', value);

  double? get isTrainerPrice => getField<double>('isTrainerPrice');
  set isTrainerPrice(double? value) =>
      setField<double>('isTrainerPrice', value);

  int? get isTrainergExp => getField<int>('isTrainergExp');
  set isTrainergExp(int? value) => setField<int>('isTrainergExp', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);

  String? get latlng => getField<String>('latlng');
  set latlng(String? value) => setField<String>('latlng', value);

  String? get isEmployeeImage => getField<String>('isEmployeeImage');
  set isEmployeeImage(String? value) =>
      setField<String>('isEmployeeImage', value);
}
