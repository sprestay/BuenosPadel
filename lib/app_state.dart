import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _onBoard = prefs.getBool('ff_onBoard') ?? _onBoard;
    });
    _safeInit(() {
      _city = prefs.getString('ff_city') ?? _city;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _onBoard = false;
  bool get onBoard => _onBoard;
  set onBoard(bool value) {
    _onBoard = value;
    prefs.setBool('ff_onBoard', value);
  }

  String _city = '';
  String get city => _city;
  set city(String value) {
    _city = value;
    prefs.setString('ff_city', value);
  }

  List<String> _typesFilterChoised = [];
  List<String> get typesFilterChoised => _typesFilterChoised;
  set typesFilterChoised(List<String> value) {
    _typesFilterChoised = value;
  }

  void addToTypesFilterChoised(String value) {
    typesFilterChoised.add(value);
  }

  void removeFromTypesFilterChoised(String value) {
    typesFilterChoised.remove(value);
  }

  void removeAtIndexFromTypesFilterChoised(int index) {
    typesFilterChoised.removeAt(index);
  }

  void updateTypesFilterChoisedAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    typesFilterChoised[index] = updateFn(_typesFilterChoised[index]);
  }

  void insertAtIndexInTypesFilterChoised(int index, String value) {
    typesFilterChoised.insert(index, value);
  }

  String _timeFilterChoised = '';
  String get timeFilterChoised => _timeFilterChoised;
  set timeFilterChoised(String value) {
    _timeFilterChoised = value;
  }

  String _distanceFilterChoised = '';
  String get distanceFilterChoised => _distanceFilterChoised;
  set distanceFilterChoised(String value) {
    _distanceFilterChoised = value;
  }

  String _filterChoisedCity = '';
  String get filterChoisedCity => _filterChoisedCity;
  set filterChoisedCity(String value) {
    _filterChoisedCity = value;
  }

  List<String> _sets = ['0:0'];
  List<String> get sets => _sets;
  set sets(List<String> value) {
    _sets = value;
  }

  void addToSets(String value) {
    sets.add(value);
  }

  void removeFromSets(String value) {
    sets.remove(value);
  }

  void removeAtIndexFromSets(int index) {
    sets.removeAt(index);
  }

  void updateSetsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sets[index] = updateFn(_sets[index]);
  }

  void insertAtIndexInSets(int index, String value) {
    sets.insert(index, value);
  }

  int _choisedClubId = 0;
  int get choisedClubId => _choisedClubId;
  set choisedClubId(int value) {
    _choisedClubId = value;
  }

  int _selectedChat = 0;
  int get selectedChat => _selectedChat;
  set selectedChat(int value) {
    _selectedChat = value;
  }

  List<int> _readedMessages = [];
  List<int> get readedMessages => _readedMessages;
  set readedMessages(List<int> value) {
    _readedMessages = value;
  }

  void addToReadedMessages(int value) {
    readedMessages.add(value);
  }

  void removeFromReadedMessages(int value) {
    readedMessages.remove(value);
  }

  void removeAtIndexFromReadedMessages(int index) {
    readedMessages.removeAt(index);
  }

  void updateReadedMessagesAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    readedMessages[index] = updateFn(_readedMessages[index]);
  }

  void insertAtIndexInReadedMessages(int index, int value) {
    readedMessages.insert(index, value);
  }

  String _code = '';
  String get code => _code;
  set code(String value) {
    _code = value;
  }

  bool _zatichka = false;
  bool get zatichka => _zatichka;
  set zatichka(bool value) {
    _zatichka = value;
  }

  DateTime? _choisedDateTrainer;
  DateTime? get choisedDateTrainer => _choisedDateTrainer;
  set choisedDateTrainer(DateTime? value) {
    _choisedDateTrainer = value;
  }

  double _telegramSafeAreaTop = 0.0;
  double get telegramSafeAreaTop => _telegramSafeAreaTop;
  set telegramSafeAreaTop(double value) {
    _telegramSafeAreaTop = value;
  }

  double _telegramSafeAreaBottom = 0.0;
  double get telegramSafeAreaBottom => _telegramSafeAreaBottom;
  set telegramSafeAreaBottom(double value) {
    _telegramSafeAreaBottom = value;
  }

  bool _calendarIsMonthTrainer = false;
  bool get calendarIsMonthTrainer => _calendarIsMonthTrainer;
  set calendarIsMonthTrainer(bool value) {
    _calendarIsMonthTrainer = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
