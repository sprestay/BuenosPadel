import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/components/cancel_game_widget.dart';
import '/components/invite_player_widget.dart';
import '/components/profile_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/is_user/components/share_game/share_game_widget.dart';
import 'dart:async';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'game_info_my_game_model.dart';
export 'game_info_my_game_model.dart';

class GameInfoMyGameWidget extends StatefulWidget {
  const GameInfoMyGameWidget({
    super.key,
    required this.game,
  });

  final GamesRow? game;

  @override
  State<GameInfoMyGameWidget> createState() => _GameInfoMyGameWidgetState();
}

class _GameInfoMyGameWidgetState extends State<GameInfoMyGameWidget> {
  late GameInfoMyGameModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GameInfoMyGameModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterFlowTimer(
          initialTime: _model.timerInitialTimeMs,
          getDisplayTime: (value) => StopWatchTimer.getDisplayTime(
            value,
            hours: false,
            milliSecond: false,
          ),
          controller: _model.timerController,
          updateStateInterval: Duration(milliseconds: 1000),
          onChanged: (value, displayTime, shouldUpdate) {
            _model.timerMilliseconds = value;
            _model.timerValue = displayTime;
            if (shouldUpdate) safeSetState(() {});
          },
          onEnded: () async {
            _model.requestedUser = null;
            _model.isAccepted = false;
            _model.isDenied = false;
            _model.isInvited = null;
            safeSetState(() {});
            _model.timerController.onResetTimer();
          },
          textAlign: TextAlign.start,
          style: FlutterFlowTheme.of(context).headlineSmall.override(
                fontFamily: FlutterFlowTheme.of(context).headlineSmallFamily,
                color: FlutterFlowTheme.of(context).secondaryBackground,
                fontSize: 0.0,
                letterSpacing: 0.0,
                useGoogleFonts:
                    !FlutterFlowTheme.of(context).headlineSmallIsCustom,
              ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: StreamBuilder<List<GamePlayerRow>>(
            stream: _model.containerSupabaseStream1 ??= SupaFlow.client
                .from("gamePlayer")
                .stream(primaryKey: ['id'])
                .eqOrNull(
                  'game',
                  widget.game?.id,
                )
                .map(
                    (list) => list.map((item) => GamePlayerRow(item)).toList()),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF070C13),
                      ),
                    ),
                  ),
                );
              }
              List<GamePlayerRow> containerGamePlayerRowList = snapshot.data!;

              return Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0.0),
                    bottomRight: Radius.circular(0.0),
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                ),
                child: StreamBuilder<List<GameRequestsRow>>(
                  stream: _model.containerSupabaseStream2 ??= SupaFlow.client
                      .from("gameRequests")
                      .stream(primaryKey: ['id'])
                      .eqOrNull(
                        'game',
                        widget.game?.id,
                      )
                      .map((list) =>
                          list.map((item) => GameRequestsRow(item)).toList()),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFF070C13),
                            ),
                          ),
                        ),
                      );
                    }
                    List<GameRequestsRow> containerGameRequestsRowList =
                        snapshot.data!;

                    return Container(
                      decoration: BoxDecoration(),
                      child: FutureBuilder<List<ChatsRow>>(
                        future: ChatsTable().querySingleRow(
                          queryFn: (q) => q.eqOrNull(
                            'isGame',
                            widget.game?.id,
                          ),
                        ),
                        builder: (context, snapshot) {
                          // Customize what your widget looks like when it's loading.
                          if (!snapshot.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF070C13),
                                  ),
                                ),
                              ),
                            );
                          }
                          List<ChatsRow> containerChatsRowList = snapshot.data!;

                          final containerChatsRow =
                              containerChatsRowList.isNotEmpty
                                  ? containerChatsRowList.first
                                  : null;

                          return Container(
                            decoration: BoxDecoration(),
                            child: FutureBuilder<List<UsersRow>>(
                              future: UsersTable().querySingleRow(
                                queryFn: (q) => q.eqOrNull(
                                  'user',
                                  currentUserUid,
                                ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Color(0xFF070C13),
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<UsersRow> meUsersRowList = snapshot.data!;

                                final meUsersRow = meUsersRowList.isNotEmpty
                                    ? meUsersRowList.first
                                    : null;

                                return Container(
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 8.0),
                                              child: Container(
                                                width: 44.0,
                                                height: 6.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFC9CACF),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.0),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Информация об игре',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          fontSize: 20.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                        ),
                                              ),
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  Navigator.pop(context);
                                                },
                                                child: Container(
                                                  width: 28.0,
                                                  height: 28.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFF7F7F7),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: Icon(
                                                      Icons.close,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 16.0, 0.0, 8.0),
                                            child: Text(
                                              'Информация об игре',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        fontSize: 13.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                            ),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                              border: Border.all(
                                                color: Color(0xFFF1F2F3),
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFF1F2F3),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(12.0, 12.0,
                                                          12.0, 12.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Flexible(
                                                        flex: 120,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            'Дата и время:',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        flex: 190,
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Text(
                                                              '${functions.formatDateTimeNew(widget.game?.date)}, ${functions.formatTimeRange(widget.game?.time?.time)}',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Onest',
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFF1F2F3),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(12.0, 12.0,
                                                          12.0, 12.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Flexible(
                                                        flex: 120,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            'Корт:',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        flex: 190,
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Text(
                                                              'Корт №${widget.game?.courtNumber?.toString()}',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Onest',
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFF1F2F3),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(12.0, 12.0,
                                                          12.0, 12.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Flexible(
                                                        flex: 120,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            'Уровень: ',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        flex: 190,
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Text(
                                                              'Уровень ${widget.game?.level} (${widget.game?.levelDigitals})',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Onest',
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFF1F2F3),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(12.0, 12.0,
                                                          12.0, 12.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Flexible(
                                                        flex: 120,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            'Тип:',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        flex: 190,
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Text(
                                                              widget.game?.isPublic ==
                                                                      true
                                                                  ? 'Публичная игра'
                                                                  : 'Приватная игра',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Onest',
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (containerGamePlayerRowList
                                                  .length ==
                                              4)
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 16.0, 0.0, 0.0),
                                              child: Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: Color(0x1E22C55E),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                12.0,
                                                                12.0,
                                                                12.0,
                                                                12.0),
                                                    child: Text(
                                                      'Готово к игре! Ваша команда собрана!',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily: 'Onest',
                                                            color: Color(
                                                                0xFF22C55E),
                                                            fontSize: 13.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (containerGamePlayerRowList
                                                  .where((e) => !_model
                                                      .deletedPlayers
                                                      .contains(e.id))
                                                  .toList()
                                                  .length <
                                              4)
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 16.0, 0.0, 0.0),
                                              child: Text(
                                                !(containerGameRequestsRowList
                                                        .where((e) => !_model
                                                            .requested
                                                            .contains(e.id))
                                                        .toList()
                                                        .isNotEmpty)
                                                    ? 'Заявки игроков'
                                                    : 'Заявки игроков: (${containerGameRequestsRowList.where((e) => !_model.requested.contains(e.id)).toList().length.toString()} новые)',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                          if (containerGamePlayerRowList
                                                  .where((e) => !_model
                                                      .deletedPlayers
                                                      .contains(e.id))
                                                  .toList()
                                                  .length <
                                              4)
                                            Builder(
                                              builder: (context) {
                                                final gameRequests =
                                                    containerGameRequestsRowList
                                                        .sortedList(
                                                            keyOf: (e) =>
                                                                e.createdAt,
                                                            desc: false)
                                                        .where((e) => !_model
                                                            .requested
                                                            .contains(e.id))
                                                        .toList();

                                                return Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: List.generate(
                                                      gameRequests.length,
                                                      (gameRequestsIndex) {
                                                    final gameRequestsItem =
                                                        gameRequests[
                                                            gameRequestsIndex];
                                                    return Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  8.0,
                                                                  0.0,
                                                                  2.0),
                                                      child: FutureBuilder<
                                                          List<UsersRow>>(
                                                        future: UsersTable()
                                                            .querySingleRow(
                                                          queryFn: (q) =>
                                                              q.eqOrNull(
                                                            'id',
                                                            gameRequestsItem
                                                                .userRequest,
                                                          ),
                                                        ),
                                                        builder: (context,
                                                            snapshot) {
                                                          // Customize what your widget looks like when it's loading.
                                                          if (!snapshot
                                                              .hasData) {
                                                            return Center(
                                                              child: SizedBox(
                                                                width: 50.0,
                                                                height: 50.0,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  valueColor:
                                                                      AlwaysStoppedAnimation<
                                                                          Color>(
                                                                    Color(
                                                                        0xFF070C13),
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                          List<UsersRow>
                                                              requestPlayerUsersRowList =
                                                              snapshot.data!;

                                                          final requestPlayerUsersRow =
                                                              requestPlayerUsersRowList
                                                                      .isNotEmpty
                                                                  ? requestPlayerUsersRowList
                                                                      .first
                                                                  : null;

                                                          return Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  _model.requestedUser =
                                                                      requestPlayerUsersRow;
                                                                  safeSetState(
                                                                      () {});
                                                                  await showModalBottomSheet(
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (context) {
                                                                      return Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            ProfileCardWidget(
                                                                          isRequest:
                                                                              true,
                                                                          user:
                                                                              requestPlayerUsersRow,
                                                                          userRequest: containerGameRequestsRowList
                                                                              .where((e) => e.userRequest == requestPlayerUsersRow.id)
                                                                              .toList()
                                                                              .firstOrNull,
                                                                          game:
                                                                              widget.game,
                                                                          isFromChat:
                                                                              false,
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).then((value) =>
                                                                      safeSetState(() =>
                                                                          _model.request =
                                                                              value));

                                                                  if (_model
                                                                          .request ==
                                                                      true) {
                                                                    await RequestAnswerTable()
                                                                        .insert({
                                                                      'isAccept':
                                                                          true,
                                                                      'user':
                                                                          requestPlayerUsersRow
                                                                              .id,
                                                                      'game': widget
                                                                          .game
                                                                          ?.id,
                                                                      'isReaded':
                                                                          false,
                                                                    });
                                                                    await GameRequestsTable()
                                                                        .delete(
                                                                      matchingRows:
                                                                          (rows) =>
                                                                              rows.eqOrNull(
                                                                        'id',
                                                                        containerGameRequestsRowList
                                                                            .where((e) =>
                                                                                e.userRequest ==
                                                                                requestPlayerUsersRow.id)
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.id,
                                                                      ),
                                                                    );
                                                                    _model.isAccepted =
                                                                        true;
                                                                    _model.isDenied =
                                                                        false;
                                                                    _model.addToRequested(
                                                                        gameRequestsItem
                                                                            .id);
                                                                    safeSetState(
                                                                        () {});
                                                                    _model
                                                                        .timerController
                                                                        .onStartTimer();
                                                                  } else {
                                                                    if (_model
                                                                            .request ==
                                                                        false) {
                                                                      await RequestAnswerTable()
                                                                          .insert({
                                                                        'isAccept':
                                                                            false,
                                                                        'user':
                                                                            requestPlayerUsersRow.id,
                                                                        'game': widget
                                                                            .game
                                                                            ?.id,
                                                                        'isReaded':
                                                                            false,
                                                                      });
                                                                      await GameRequestsTable()
                                                                          .delete(
                                                                        matchingRows:
                                                                            (rows) =>
                                                                                rows.eqOrNull(
                                                                          'id',
                                                                          containerGameRequestsRowList
                                                                              .where((e) => e.userRequest == requestPlayerUsersRow.id)
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.id,
                                                                        ),
                                                                      );
                                                                      _model.isAccepted =
                                                                          false;
                                                                      _model.isDenied =
                                                                          true;
                                                                      _model.addToRequested(
                                                                          gameRequestsItem
                                                                              .id);
                                                                      safeSetState(
                                                                          () {});
                                                                      _model
                                                                          .timerController
                                                                          .onStartTimer();
                                                                    } else {
                                                                      _model.requestedUser =
                                                                          null;
                                                                      _model.isAccepted =
                                                                          false;
                                                                      _model.isDenied =
                                                                          false;
                                                                      safeSetState(
                                                                          () {});
                                                                    }
                                                                  }

                                                                  _model.refresh =
                                                                      false;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.refresh =
                                                                      true;
                                                                  safeSetState(
                                                                      () {});

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Color(
                                                                        0xFFF7F7F7),
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                                      bottomLeft:
                                                                          Radius.circular(
                                                                              valueOrDefault<double>(
                                                                        gameRequestsIndex ==
                                                                                valueOrDefault<int>(
                                                                                  containerGameRequestsRowList.length - 1,
                                                                                  0,
                                                                                )
                                                                            ? 12.0
                                                                            : 0.0,
                                                                        0.0,
                                                                      )),
                                                                      bottomRight:
                                                                          Radius.circular(
                                                                              valueOrDefault<double>(
                                                                        gameRequestsIndex ==
                                                                                valueOrDefault<int>(
                                                                                  containerGameRequestsRowList.length - 1,
                                                                                  0,
                                                                                )
                                                                            ? 12.0
                                                                            : 0.0,
                                                                        0.0,
                                                                      )),
                                                                      topLeft: Radius
                                                                          .circular(
                                                                              valueOrDefault<double>(
                                                                        gameRequestsIndex ==
                                                                                0
                                                                            ? 12.0
                                                                            : 0.0,
                                                                        0.0,
                                                                      )),
                                                                      topRight:
                                                                          Radius.circular(
                                                                              valueOrDefault<double>(
                                                                        gameRequestsIndex ==
                                                                                0
                                                                            ? 12.0
                                                                            : 0.0,
                                                                        0.0,
                                                                      )),
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            12.0,
                                                                            12.0,
                                                                            12.0),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            AvatarWidget(
                                                                              key: Key('Keyjb6_${gameRequestsIndex}_of_${gameRequests.length}'),
                                                                              user: requestPlayerUsersRow!,
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    '${requestPlayerUsersRow.firstName} ${requestPlayerUsersRow.lastName}',
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: 'Onest',
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.bold,
                                                                                        ),
                                                                                  ),
                                                                                  Text(
                                                                                    'Уровень ${requestPlayerUsersRow.level}',
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                          color: Color(0xFF94969E),
                                                                                          fontSize: 13.0,
                                                                                          letterSpacing: 0.0,
                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                        ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children:
                                                                              [
                                                                            FlutterFlowIconButton(
                                                                              borderRadius: 8.0,
                                                                              buttonSize: 36.0,
                                                                              fillColor: Color(0x1F22C55E),
                                                                              icon: Icon(
                                                                                Icons.check_circle_outlined,
                                                                                color: Color(0xFF22C55E),
                                                                                size: 20.0,
                                                                              ),
                                                                              onPressed: () async {
                                                                                unawaited(
                                                                                  () async {
                                                                                    _model.apiResultlfi = await SendNotificationCall.call(
                                                                                      telegramId: requestPlayerUsersRow.telegramId,
                                                                                      text: 'Организатор ${meUsersRow?.firstName} принял вашу заявку на участие в игре ${dateTimeFormat(
                                                                                        "dd.MM.yyyy",
                                                                                        widget.game?.date,
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      )} в ${dateTimeFormat(
                                                                                        "Hm",
                                                                                        widget.game?.time?.time,
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      )}. Удачной игры!',
                                                                                    );
                                                                                  }(),
                                                                                );
                                                                                await GamePlayerTable().insert({
                                                                                  'game': widget.game?.id,
                                                                                  'player': requestPlayerUsersRow.id,
                                                                                  'isEnded': false,
                                                                                  'club': widget.game?.club,
                                                                                });
                                                                                await RequestAnswerTable().insert({
                                                                                  'isAccept': true,
                                                                                  'user': requestPlayerUsersRow.id,
                                                                                  'game': widget.game?.id,
                                                                                  'isReaded': false,
                                                                                });
                                                                                _model.requestedUser = requestPlayerUsersRow;
                                                                                _model.isAccepted = true;
                                                                                _model.isDenied = false;
                                                                                _model.addToRequested(gameRequestsItem.id);
                                                                                safeSetState(() {});
                                                                                _model.timerController.onStartTimer();
                                                                                await GameRequestsTable().delete(
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    containerGameRequestsRowList.where((e) => e.userRequest == requestPlayerUsersRow.id).toList().firstOrNull?.id,
                                                                                  ),
                                                                                );
                                                                                _model.refresh = false;
                                                                                safeSetState(() {});
                                                                                _model.refresh = true;
                                                                                safeSetState(() {});
                                                                                await ChatUserTable().insert({
                                                                                  'chat': containerChatsRow?.id,
                                                                                  'user': requestPlayerUsersRow.id,
                                                                                });
                                                                                await MessagesTable().insert({
                                                                                  'text': '${requestPlayerUsersRow.firstName} присоединился к игре',
                                                                                  'chat': containerChatsRow?.id,
                                                                                });

                                                                                safeSetState(() {});
                                                                              },
                                                                            ),
                                                                            FlutterFlowIconButton(
                                                                              borderRadius: 8.0,
                                                                              buttonSize: 36.0,
                                                                              fillColor: Color(0x1EEF4444),
                                                                              icon: Icon(
                                                                                FFIcons.kcloseCircle,
                                                                                color: Color(0xFFEF4444),
                                                                                size: 20.0,
                                                                              ),
                                                                              onPressed: () async {
                                                                                unawaited(
                                                                                  () async {
                                                                                    _model.apiResult7rm = await SendNotificationCall.call(
                                                                                      telegramId: requestPlayerUsersRow.telegramId,
                                                                                      text: 'Организатор ${meUsersRow?.firstName} отклонил вашу заявку на участие в игре ${dateTimeFormat(
                                                                                        "dd.MM.yyyy",
                                                                                        widget.game?.date,
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      )} в ${dateTimeFormat(
                                                                                        "Hm",
                                                                                        widget.game?.time?.time,
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      )}. Вы можете подать заявку на другие игры!',
                                                                                    );
                                                                                  }(),
                                                                                );
                                                                                _model.requestedUser = requestPlayerUsersRow;
                                                                                _model.isAccepted = false;
                                                                                _model.isDenied = true;
                                                                                _model.addToRequested(gameRequestsItem.id);
                                                                                safeSetState(() {});
                                                                                _model.answers = await RequestAnswerTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'user',
                                                                                        requestPlayerUsersRow.id,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'isReaded',
                                                                                        false,
                                                                                      ),
                                                                                );
                                                                                if (!(_model.answers != null && (_model.answers)!.isNotEmpty)) {
                                                                                  await RequestAnswerTable().insert({
                                                                                    'isAccept': false,
                                                                                    'user': requestPlayerUsersRow.id,
                                                                                    'game': widget.game?.id,
                                                                                    'isReaded': false,
                                                                                  });
                                                                                }
                                                                                _model.timerController.onStartTimer();
                                                                                await GameRequestsTable().delete(
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    gameRequestsItem.id,
                                                                                  ),
                                                                                );
                                                                                _model.refresh = false;
                                                                                safeSetState(() {});
                                                                                _model.refresh = true;
                                                                                safeSetState(() {});

                                                                                safeSetState(() {});
                                                                              },
                                                                            ),
                                                                          ].divide(SizedBox(width: 8.0)),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 2.0)),
                                                          );
                                                        },
                                                      ),
                                                    );
                                                  }),
                                                );
                                              },
                                            ),
                                          if ((containerGamePlayerRowList
                                                      .where((e) => !_model
                                                          .deletedPlayers
                                                          .contains(e.id))
                                                      .toList()
                                                      .length <
                                                  4) &&
                                              !(containerGameRequestsRowList
                                                  .where((e) => !_model
                                                      .requested
                                                      .contains(e.id))
                                                  .toList()
                                                  .isNotEmpty))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                  border: Border.all(
                                                    color: Color(0xFFF1F2F3),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(12.0, 12.0,
                                                          12.0, 12.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        'Ожидаем новых игроков!',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              fontSize: 13.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    2.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Пока никто не подал заявку на участие. Используйте кнопку «Пригласить игрока» или поделитесь ссылкой на игру, чтобы найти соперников.',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 16.0, 0.0, 0.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Текущие участники',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        fontSize: 13.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                                Text(
                                                  '${containerGamePlayerRowList.length.toString()}/4',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMediumFamily,
                                                        color:
                                                            Color(0xFF94969E),
                                                        fontSize: 13.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMediumIsCustom,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Builder(
                                            builder: (context) {
                                              final players =
                                                  containerGamePlayerRowList
                                                      .sortedList(
                                                          keyOf: (e) =>
                                                              e.createdAt,
                                                          desc: false)
                                                      .where((e) => !_model
                                                          .deletedPlayers
                                                          .contains(e.id))
                                                      .toList();

                                              return Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: List.generate(
                                                    players.length,
                                                    (playersIndex) {
                                                  final playersItem =
                                                      players[playersIndex];
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 8.0,
                                                                0.0, 2.0),
                                                    child: FutureBuilder<
                                                        List<UsersRow>>(
                                                      future: UsersTable()
                                                          .querySingleRow(
                                                        queryFn: (q) =>
                                                            q.eqOrNull(
                                                          'id',
                                                          playersItem.player,
                                                        ),
                                                      ),
                                                      builder:
                                                          (context, snapshot) {
                                                        // Customize what your widget looks like when it's loading.
                                                        if (!snapshot.hasData) {
                                                          return Center(
                                                            child: SizedBox(
                                                              width: 50.0,
                                                              height: 50.0,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                valueColor:
                                                                    AlwaysStoppedAnimation<
                                                                        Color>(
                                                                  Color(
                                                                      0xFF070C13),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                        List<UsersRow>
                                                            playerUsersRowList =
                                                            snapshot.data!;

                                                        final playerUsersRow =
                                                            playerUsersRowList
                                                                    .isNotEmpty
                                                                ? playerUsersRowList
                                                                    .first
                                                                : null;

                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) {
                                                                    return Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          ProfileCardWidget(
                                                                        isRequest:
                                                                            false,
                                                                        user:
                                                                            playerUsersRow,
                                                                        isFromChat:
                                                                            false,
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(
                                                                        () {}));
                                                              },
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Color(
                                                                      0xFFF7F7F7),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .only(
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                            valueOrDefault<double>(
                                                                      playersIndex ==
                                                                              valueOrDefault<int>(
                                                                                containerGamePlayerRowList.length - 1,
                                                                                0,
                                                                              )
                                                                          ? 12.0
                                                                          : 0.0,
                                                                      0.0,
                                                                    )),
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            valueOrDefault<double>(
                                                                      playersIndex ==
                                                                              valueOrDefault<int>(
                                                                                containerGamePlayerRowList.length - 1,
                                                                                0,
                                                                              )
                                                                          ? 12.0
                                                                          : 0.0,
                                                                      0.0,
                                                                    )),
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            valueOrDefault<double>(
                                                                      playersIndex ==
                                                                              0
                                                                          ? 12.0
                                                                          : 0.0,
                                                                      0.0,
                                                                    )),
                                                                    topRight: Radius
                                                                        .circular(
                                                                            valueOrDefault<double>(
                                                                      playersIndex ==
                                                                              0
                                                                          ? 12.0
                                                                          : 0.0,
                                                                      0.0,
                                                                    )),
                                                                  ),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          12.0,
                                                                          12.0,
                                                                          12.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          AvatarWidget(
                                                                            key:
                                                                                Key('Keyg9q_${playersIndex}_of_${players.length}'),
                                                                            user:
                                                                                playerUsersRow!,
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                8.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Text(
                                                                                  '${playerUsersRow.firstName} ${playerUsersRow.lastName}',
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        fontFamily: 'Onest',
                                                                                        fontSize: 15.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                ),
                                                                                Text(
                                                                                  'Уровень ${playerUsersRow.level}',
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                        color: Color(0xFF94969E),
                                                                                        fontSize: 13.0,
                                                                                        letterSpacing: 0.0,
                                                                                        useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                      ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          Stack(
                                                                            children: [
                                                                              if (widget.game?.creator == playerUsersRow.id)
                                                                                Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: Color(0x1E79AC2B),
                                                                                    borderRadius: BorderRadius.circular(8.0),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                                                                                          child: Icon(
                                                                                            FFIcons.kuserCircle,
                                                                                            color: Color(0xFF79AC2B),
                                                                                            size: 12.0,
                                                                                          ),
                                                                                        ),
                                                                                        Text(
                                                                                          'Организатор',
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                fontFamily: 'Onest',
                                                                                                color: Color(0xFF79AC2B),
                                                                                                fontSize: 11.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.bold,
                                                                                              ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              if (widget.game?.creator != playerUsersRow.id)
                                                                                Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: Colors.white,
                                                                                    borderRadius: BorderRadius.circular(8.0),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                                                                                          child: Icon(
                                                                                            FFIcons.kplayingTennis,
                                                                                            color: Color(0xFF1A1F16),
                                                                                            size: 12.0,
                                                                                          ),
                                                                                        ),
                                                                                        Text(
                                                                                          'Игрок',
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                fontFamily: 'Onest',
                                                                                                color: Color(0xFF1A1F16),
                                                                                                fontSize: 11.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.bold,
                                                                                              ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                            ],
                                                                          ),
                                                                          if (widget.game?.creator !=
                                                                              playerUsersRow.id)
                                                                            FlutterFlowIconButton(
                                                                              borderRadius: 8.0,
                                                                              buttonSize: 28.0,
                                                                              fillColor: Color(0xFFF7F7F7),
                                                                              icon: Icon(
                                                                                Icons.close,
                                                                                color: Color(0xFF94969E),
                                                                                size: 14.0,
                                                                              ),
                                                                              onPressed: () async {
                                                                                await GamePlayerTable().delete(
                                                                                  matchingRows: (rows) => rows
                                                                                      .eqOrNull(
                                                                                        'player',
                                                                                        playerUsersRow.id,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'game',
                                                                                        widget.game?.id,
                                                                                      ),
                                                                                );
                                                                                _model.addToDeletedPlayers(playersItem.id);
                                                                                safeSetState(() {});
                                                                                _model.apiResultlfihhh = await SendNotificationCall.call(
                                                                                  telegramId: playerUsersRow.telegramId,
                                                                                  text: 'Организатор ${meUsersRow?.firstName} отменил ваше участие в игре ${dateTimeFormat(
                                                                                    "dd.MM.yyyy",
                                                                                    widget.game?.date,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  )} в ${dateTimeFormat(
                                                                                    "Hm",
                                                                                    widget.game?.time?.time,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  )}.',
                                                                                );

                                                                                safeSetState(() {});
                                                                              },
                                                                            ),
                                                                        ].divide(SizedBox(width: 8.0)),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 2.0)),
                                                        );
                                                      },
                                                    ),
                                                  );
                                                }),
                                              );
                                            },
                                          ),
                                          Flexible(
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 16.0, 0.0, 16.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (widget.game?.isStarted ==
                                                      false)
                                                    Flexible(
                                                      child: Stack(
                                                        children: [
                                                          if (containerGamePlayerRowList
                                                                  .where((e) => !_model
                                                                      .deletedPlayers
                                                                      .contains(
                                                                          e.id))
                                                                  .toList()
                                                                  .length <
                                                              4)
                                                            FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) {
                                                                    return Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          InvitePlayerWidget(
                                                                        game: widget
                                                                            .game!,
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(() =>
                                                                        _model.nickname =
                                                                            value));

                                                                _model.isInvited =
                                                                    _model
                                                                        .nickname;
                                                                _model.isDenied =
                                                                    false;
                                                                _model.isAccepted =
                                                                    false;
                                                                _model.requestedUser =
                                                                    null;
                                                                safeSetState(
                                                                    () {});
                                                                _model
                                                                    .timerController
                                                                    .onStartTimer();

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text:
                                                                  'Пригласить игрока',
                                                              icon: Icon(
                                                                FFIcons
                                                                    .kusersGroupTwoRounded,
                                                                size: 15.0,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                width: double
                                                                    .infinity,
                                                                height: 42.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'Onest',
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          13.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                elevation: 0.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12.0),
                                                              ),
                                                            ),
                                                          if (containerGamePlayerRowList
                                                                  .where((e) => !_model
                                                                      .deletedPlayers
                                                                      .contains(
                                                                          e.id))
                                                                  .toList()
                                                                  .length ==
                                                              4)
                                                            FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                await GamesTable()
                                                                    .update(
                                                                  data: {
                                                                    'isStarted':
                                                                        true,
                                                                    'dateTimeStart':
                                                                        supaSerialize<DateTime>(
                                                                            getCurrentTimestamp),
                                                                  },
                                                                  matchingRows:
                                                                      (rows) =>
                                                                          rows.eqOrNull(
                                                                    'id',
                                                                    widget.game
                                                                        ?.id,
                                                                  ),
                                                                );

                                                                context
                                                                    .pushNamed(
                                                                  GamePageWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'game':
                                                                        serializeParam(
                                                                      widget
                                                                          .game,
                                                                      ParamType
                                                                          .SupabaseRow,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              text:
                                                                  'Начать игру',
                                                              icon: Icon(
                                                                FFIcons
                                                                    .ktennisRacket,
                                                                size: 15.0,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                width: double
                                                                    .infinity,
                                                                height: 42.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'Onest',
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          13.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                elevation: 0.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12.0),
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                        ChatGameWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'me': serializeParam(
                                                            meUsersRow,
                                                            ParamType
                                                                .SupabaseRow,
                                                          ),
                                                          'chat':
                                                              serializeParam(
                                                            containerChatsRow,
                                                            ParamType
                                                                .SupabaseRow,
                                                          ),
                                                          'game':
                                                              serializeParam(
                                                            widget.game,
                                                            ParamType
                                                                .SupabaseRow,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                                    child: Container(
                                                      width: 42.0,
                                                      height: 42.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF7F7F7),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Icon(
                                                          FFIcons.kdialog,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          size: 20.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        context: context,
                                                        builder: (context) {
                                                          return Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                ShareGameWidget(
                                                              game:
                                                                  widget.game!,
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    child: Container(
                                                      width: 42.0,
                                                      height: 42.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF7F7F7),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Icon(
                                                          Icons.share_outlined,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          size: 20.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        context: context,
                                                        builder: (context) {
                                                          return Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                CancelGameWidget(
                                                              game:
                                                                  widget.game!,
                                                              gamePlayers:
                                                                  containerGamePlayerRowList,
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() =>
                                                              _model.cancel =
                                                                  value));

                                                      if (_model.cancel ==
                                                          true) {
                                                        Navigator.pop(
                                                            context, 'cancel');
                                                      }

                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: 42.0,
                                                      height: 42.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF7F7F7),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Icon(
                                                          FFIcons.klogout2,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          size: 20.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        if (_model.isAccepted == true)
          Align(
            alignment: AlignmentDirectional(0.0, 1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 30.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF22C55E),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outlined,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 18.0,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '«${_model.requestedUser?.firstName}»',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                                Text(
                                  'присоединился(лась) к вашей игре!',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.isAccepted = false;
                          _model.isDenied = false;
                          _model.requestedUser = null;
                          safeSetState(() {});
                          _model.timerController.onStopTimer();
                          _model.timerController.onResetTimer();
                        },
                        child: Icon(
                          Icons.close,
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          size: 24.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (_model.isDenied == true)
          Align(
            alignment: AlignmentDirectional(0.0, 1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 30.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF1A1F16),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outlined,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 18.0,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Вы отклонили заявку',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                                Text(
                                  'от «${'${_model.requestedUser?.firstName} ${_model.requestedUser?.lastName}'}»',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          await GameRequestsTable().insert({
                            'game': widget.game?.id,
                            'userRequest': _model.requestedUser?.id,
                          });
                          _model.requestedUser = null;
                          _model.isAccepted = false;
                          _model.isDenied = false;
                          safeSetState(() {});
                          _model.timerController.onStopTimer();
                          _model.timerController.onResetTimer();
                        },
                        child: Text(
                          'Отменить',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Onest',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (_model.isInvited != null && _model.isInvited != '')
          Align(
            alignment: AlignmentDirectional(0.0, 1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 30.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF22C55E),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle_outlined,
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              size: 18.0,
                            ),
                            Flexible(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  'Приглашение игроку ${_model.isInvited} отправлено',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.requestedUser = null;
                            _model.isAccepted = false;
                            _model.isDenied = false;
                            _model.isInvited = null;
                            safeSetState(() {});
                            _model.timerController.onStopTimer();
                            _model.timerController.onResetTimer();
                          },
                          child: Icon(
                            Icons.close,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 24.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
