// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<void> endAllGamePlayersWithScore(
  List<GamePlayerRow> gamePlayers,
  String score,
) async {
  final ids = gamePlayers.map((e) => e.id).whereType<String>().toList();

  if (ids.isEmpty) return;

  await SupaFlow.client
      .from('gamePlayer')
      .update({
        'isEnded': true,
        'score': score,
      })
      .inFilter('id', ids)
      .then((value) => null); // или обработай результат, если нужно
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
