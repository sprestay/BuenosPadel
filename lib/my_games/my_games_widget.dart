import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/game_canceled_widget.dart';
import '/components/game_info_coach_widget.dart';
import '/components/game_info_joined_widget.dart';
import '/components/game_info_my_game_widget.dart';
import '/components/game_widget.dart';
import '/components/request_accepted_widget.dart';
import '/components/request_denied_widget.dart';
import '/components/u_got_game_invite_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'my_games_model.dart';
export 'my_games_model.dart';

class MyGamesWidget extends StatefulWidget {
  const MyGamesWidget({super.key});

  static String routeName = 'myGames';
  static String routePath = 'myGames';

  @override
  State<MyGamesWidget> createState() => _MyGamesWidgetState();
}

class _MyGamesWidgetState extends State<MyGamesWidget> {
  late MyGamesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyGamesModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.user = await UsersTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'user',
          currentUserUid,
        ),
      );
      _model.gamesNotEnded = await GamePlayerTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'isEnded',
              false,
            )
            .eqOrNull(
              'player',
              _model.user?.firstOrNull?.id,
            ),
      );
      _model.gamesNotEndedQuery = await GamesTable().queryRows(
        queryFn: (q) => q
            .inFilterOrNull(
              'id',
              _model.gamesNotEnded?.map((e) => e.game).withoutNulls.toList(),
            )
            .eqOrNull(
              'isStarted',
              false,
            ),
      );
      _model.gamesNotEndedState =
          _model.gamesNotEndedQuery!.toList().cast<GamesRow>();
      safeSetState(() {});
      while (_model.gamesNotEndedState.isNotEmpty) {
        if (functions.isPastDateTime(
            _model.gamesNotEndedState.firstOrNull?.date,
            functions.addMinutes(
                _model.gamesNotEndedState.firstOrNull?.time?.time, 90))) {
          _model.playersCountCancel = await GamePlayerTable().queryRows(
            queryFn: (q) => q.eqOrNull(
              'game',
              _model.gamesNotEndedState.firstOrNull?.id,
            ),
          );
          if (_model.playersCountCancel!.length < 4) {
            _model
                .addToGamesToCancel(_model.gamesNotEndedState.firstOrNull!.id);
            safeSetState(() {});
          }
        }
        _model.removeAtIndexFromGamesNotEndedState(0);
        safeSetState(() {});
      }
      await GamesTable().update(
        data: {
          'isCanceled': true,
        },
        matchingRows: (rows) => rows.inFilterOrNull(
          'id',
          _model.gamesToCancel,
        ),
      );
      await GamePlayerTable().delete(
        matchingRows: (rows) => rows.inFilterOrNull(
          'game',
          _model.gamesToCancel,
        ),
      );
      _model.gamesToCancel = [];
      safeSetState(() {});
      _model.canceledGames = await GameCanceledTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'user',
              _model.user?.firstOrNull?.id,
            )
            .eqOrNull(
              'isReaded',
              false,
            ),
      );
      if (_model.canceledGames != null && (_model.canceledGames)!.isNotEmpty) {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: GameCanceledWidget(
                  gameCancel: _model.canceledGames!.firstOrNull!,
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));

        await GameCanceledTable().update(
          data: {
            'isReaded': true,
          },
          matchingRows: (rows) => rows.eqOrNull(
            'id',
            _model.canceledGames?.firstOrNull?.id,
          ),
        );
      }
      _model.requests = await RequestAnswerTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'user',
              _model.user?.firstOrNull?.id,
            )
            .eqOrNull(
              'isReaded',
              false,
            ),
      );
      if (_model.requests != null && (_model.requests)!.isNotEmpty) {
        if (_model.requests?.firstOrNull?.isAccept == true) {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: RequestAcceptedWidget(
                    request: _model.requests!.firstOrNull!,
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        } else {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) {
              return GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: RequestDeniedWidget(),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        }

        await RequestAnswerTable().update(
          data: {
            'isReaded': true,
          },
          matchingRows: (rows) => rows.eqOrNull(
            'id',
            _model.requests?.firstOrNull?.id,
          ),
        );
      }
      _model.invites = await GameInvitesTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'user',
              _model.user?.firstOrNull?.id,
            )
            .eqOrNull(
              'isReaded',
              false,
            ),
      );
      if (_model.invites != null && (_model.invites)!.isNotEmpty) {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: UGotGameInviteWidget(
                  gameInvite: _model.invites!.firstOrNull!,
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Title(
        title: 'myGames',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFFF7F7F7),
            body: SafeArea(
              top: true,
              child: StreamBuilder<List<UsersRow>>(
                stream: _model.stackSupabaseStream ??= SupaFlow.client
                    .from("users")
                    .stream(primaryKey: ['id'])
                    .eqOrNull(
                      'user',
                      currentUserUid,
                    )
                    .map((list) => list.map((item) => UsersRow(item)).toList()),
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
                  List<UsersRow> stackUsersRowList = snapshot.data!;

                  final stackUsersRow = stackUsersRowList.isNotEmpty
                      ? stackUsersRowList.first
                      : null;

                  return Stack(
                    children: [
                      FlutterFlowTimer(
                        initialTime: _model.timerInitialTimeMs,
                        getDisplayTime: (value) =>
                            StopWatchTimer.getDisplayTime(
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
                          _model.isQuit = false;
                          _model.isCanceled = false;
                          safeSetState(() {});
                          _model.timerController.onResetTimer();
                        },
                        textAlign: TextAlign.start,
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .headlineSmallFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  fontSize: 0.0,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .headlineSmallIsCustom,
                                ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 16.0, 16.0, 70.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    4.0, 4.0, 4.0, 4.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Flexible(
                                      child: FFButtonWidget(
                                        onPressed: () {
                                          print('Button pressed ...');
                                        },
                                        text: 'Мои игры',
                                        icon: Icon(
                                          FFIcons.ktennisRacket,
                                          size: 12.0,
                                        ),
                                        options: FFButtonOptions(
                                          width: double.infinity,
                                          height: 32.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 2.0, 0.0, 0.0),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmallFamily,
                                                color: Colors.white,
                                                fontSize: 13.0,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .titleSmallIsCustom,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          context.pushNamed(
                                              FindGameWidget.routeName);
                                        },
                                        text: 'Найти игру',
                                        icon: Icon(
                                          FFIcons.kmagnifer,
                                          size: 10.0,
                                        ),
                                        options: FFButtonOptions(
                                          width: double.infinity,
                                          height: 32.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: Colors.white,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmallFamily,
                                                color: Color(0xFF94969E),
                                                fontSize: 13.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .titleSmallIsCustom,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          context.pushNamed(
                                              TournamentsPageWidget.routeName);
                                        },
                                        text: 'Турниры',
                                        icon: Icon(
                                          FFIcons.kcupStar,
                                          size: 10.0,
                                        ),
                                        options: FFButtonOptions(
                                          width: double.infinity,
                                          height: 32.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryText,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmallFamily,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                fontSize: 13.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .titleSmallIsCustom,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Flexible(
                              child: StreamBuilder<List<GamePlayerRow>>(
                                stream: _model.containerSupabaseStream1 ??=
                                    SupaFlow.client
                                        .from("gamePlayer")
                                        .stream(primaryKey: ['id'])
                                        .eqOrNull(
                                          'player',
                                          stackUsersRow?.id,
                                        )
                                        .map((list) => list
                                            .map((item) => GamePlayerRow(item))
                                            .toList()),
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
                                  List<GamePlayerRow>
                                      containerGamePlayerRowList =
                                      snapshot.data!;

                                  return Container(
                                    decoration: BoxDecoration(),
                                    child: StreamBuilder<List<GamesRow>>(
                                      stream: _model
                                              .containerSupabaseStream2 ??=
                                          SupaFlow.client
                                              .from("games")
                                              .stream(primaryKey: ['id'])
                                              .inFilterOrNull(
                                                'id',
                                                containerGamePlayerRowList
                                                    .map((e) => e.game)
                                                    .withoutNulls
                                                    .toList(),
                                              )
                                              .map((list) => list
                                                  .map((item) => GamesRow(item))
                                                  .toList()),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 50.0,
                                              height: 50.0,
                                              child: CircularProgressIndicator(
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  Color(0xFF070C13),
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        List<GamesRow> containerGamesRowList =
                                            snapshot.data!;

                                        return Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              if (containerGamesRowList
                                                  .where((e) =>
                                                      (e.isCanceled == false) &&
                                                      (e.club ==
                                                          stackUsersRow
                                                              ?.club) &&
                                                      !_model.quitGames
                                                          .contains(e.id))
                                                  .toList()
                                                  .isNotEmpty)
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 16.0, 0.0, 0.0),
                                                  child: SingleChildScrollView(
                                                    scrollDirection:
                                                        Axis.horizontal,
                                                    child: Row(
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
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.isComing =
                                                                false;
                                                            _model.isMine =
                                                                false;
                                                            safeSetState(() {});
                                                          },
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: (_model.isComing ==
                                                                          false) &&
                                                                      (_model.isMine ==
                                                                          false)
                                                                  ? Color(
                                                                      0x1E79AC2B)
                                                                  : Colors
                                                                      .white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.0),
                                                              border:
                                                                  Border.all(
                                                                color: (_model.isComing ==
                                                                            false) &&
                                                                        (_model.isMine ==
                                                                            false)
                                                                    ? Color(
                                                                        0xFF79AC2B)
                                                                    : Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          8.0,
                                                                          12.0,
                                                                          8.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            4.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kwidget,
                                                                      color: (_model.isComing ==
                                                                                  false) &&
                                                                              (_model.isMine ==
                                                                                  false)
                                                                          ? Color(
                                                                              0xFF6B9625)
                                                                          : Color(
                                                                              0xFF94969E),
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Все',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          color: (_model.isComing == false) && (_model.isMine == false)
                                                                              ? Color(0xFF6B9625)
                                                                              : Color(0xFF94969E),
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.isComing =
                                                                true;
                                                            _model.isMine =
                                                                false;
                                                            safeSetState(() {});
                                                          },
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: _model
                                                                          .isComing ==
                                                                      true
                                                                  ? Color(
                                                                      0x1E79AC2B)
                                                                  : Colors
                                                                      .white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.0),
                                                              border:
                                                                  Border.all(
                                                                color: _model
                                                                            .isComing ==
                                                                        true
                                                                    ? Color(
                                                                        0xFF79AC2B)
                                                                    : Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          8.0,
                                                                          12.0,
                                                                          8.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            4.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kstopwatch,
                                                                      color: _model.isComing ==
                                                                              true
                                                                          ? Color(
                                                                              0xFF6B9625)
                                                                          : Color(
                                                                              0xFF94969E),
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Предстоящие',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          color: _model.isComing == true
                                                                              ? Color(0xFF6B9625)
                                                                              : Color(0xFF94969E),
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.isComing =
                                                                false;
                                                            _model.isMine =
                                                                true;
                                                            safeSetState(() {});
                                                          },
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: _model
                                                                          .isMine ==
                                                                      true
                                                                  ? Color(
                                                                      0x1E79AC2B)
                                                                  : Colors
                                                                      .white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.0),
                                                              border:
                                                                  Border.all(
                                                                color: _model
                                                                            .isMine ==
                                                                        true
                                                                    ? Color(
                                                                        0xFF79AC2B)
                                                                    : Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          8.0,
                                                                          12.0,
                                                                          8.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            4.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kuserCircle,
                                                                      color: _model.isMine ==
                                                                              true
                                                                          ? Color(
                                                                              0xFF6B9625)
                                                                          : Color(
                                                                              0xFF94969E),
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Мои организации',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          color: _model.isMine == true
                                                                              ? Color(0xFF6B9625)
                                                                              : Color(0xFF94969E),
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 8.0)),
                                                    ),
                                                  ),
                                                ),
                                              Flexible(
                                                child: Stack(
                                                  children: [
                                                    Stack(
                                                      children: [
                                                        if (!(containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id))
                                                                .toList()
                                                                .isNotEmpty) &&
                                                            ((_model.isMine ==
                                                                    false) &&
                                                                (_model.isComing ==
                                                                    false)))
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Container(
                                                                    width: 40.0,
                                                                    height:
                                                                        40.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12.0),
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Icon(
                                                                        FFIcons
                                                                            .ktennis,
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        size:
                                                                            24.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Ваш корт ждет новых побед!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          fontSize:
                                                                              17.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w800,
                                                                        ),
                                                                  ),
                                                                  Text(
                                                                    'Создайте свою первую игру, пригласите друзей или присоединитесь к уже существующим матчам. Приключения на корте ждут!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        if (!(containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id) &&
                                                                    (e.creator ==
                                                                        stackUsersRow
                                                                            ?.id))
                                                                .toList()
                                                                .isNotEmpty) &&
                                                            (_model.isMine ==
                                                                true))
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Container(
                                                                    width: 40.0,
                                                                    height:
                                                                        40.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12.0),
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Icon(
                                                                        FFIcons
                                                                            .ktennis,
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        size:
                                                                            24.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Ваш корт ждет новых побед!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          fontSize:
                                                                              17.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w800,
                                                                        ),
                                                                  ),
                                                                  Text(
                                                                    'Создайте свою игру!\nПриключения на корте ждут!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        if (!(containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isEnded == false) &&
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id) &&
                                                                    !functions.isPastDateTime(
                                                                        e.date,
                                                                        functions.addMinutes(
                                                                            e.time
                                                                                ?.time,
                                                                            90)))
                                                                .toList()
                                                                .isNotEmpty) &&
                                                            (_model.isComing ==
                                                                true))
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Container(
                                                                    width: 40.0,
                                                                    height:
                                                                        40.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12.0),
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Icon(
                                                                        FFIcons
                                                                            .ktennis,
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        size:
                                                                            24.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Ваш корт ждет новых побед!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
                                                                          fontSize:
                                                                              17.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w800,
                                                                        ),
                                                                  ),
                                                                  Text(
                                                                    'Создайте свою игру, пригласите друзей или присоединитесь к уже существующим матчам. Приключения на корте ждут!',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        if (() {
                                                          if (_model.isMine ==
                                                              true) {
                                                            return containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id) &&
                                                                    (e.creator ==
                                                                        stackUsersRow
                                                                            ?.id))
                                                                .toList()
                                                                .sortedList(
                                                                    keyOf: (e) => functions.combineDateAndTime(
                                                                        e.date!,
                                                                        e.time!
                                                                            .time
                                                                            .toString()),
                                                                    desc:
                                                                        false);
                                                          } else if (_model
                                                                  .isComing ==
                                                              true) {
                                                            return containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isEnded == false) &&
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id) &&
                                                                    !functions.isPastDateTime(
                                                                        e.date,
                                                                        functions.addMinutes(
                                                                            e.time
                                                                                ?.time,
                                                                            90)))
                                                                .toList()
                                                                .sortedList(
                                                                    keyOf: (e) => functions.combineDateAndTime(
                                                                        e.date!,
                                                                        e.time!
                                                                            .time
                                                                            .toString()),
                                                                    desc:
                                                                        false);
                                                          } else {
                                                            return containerGamesRowList
                                                                .where((e) =>
                                                                    (e.isCanceled ==
                                                                        false) &&
                                                                    (e.club ==
                                                                        stackUsersRow
                                                                            ?.club) &&
                                                                    !_model
                                                                        .quitGames
                                                                        .contains(e
                                                                            .id))
                                                                .toList()
                                                                .sortedList(
                                                                    keyOf: (e) => functions.combineDateAndTime(
                                                                        e.date!,
                                                                        e.time!
                                                                            .time
                                                                            .toString()),
                                                                    desc:
                                                                        false);
                                                          }
                                                        }()
                                                            .isNotEmpty)
                                                          SingleChildScrollView(
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          16.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Builder(
                                                                    builder:
                                                                        (context) {
                                                                      final games =
                                                                          () {
                                                                        if (_model.isMine ==
                                                                            true) {
                                                                          return containerGamesRowList
                                                                              .where((e) => (e.isCanceled == false) && (e.club == stackUsersRow?.club) && !_model.quitGames.contains(e.id) && (e.creator == stackUsersRow?.id))
                                                                              .toList()
                                                                              .sortedList(keyOf: (e) => functions.combineDateAndTime(e.date!, e.time!.time.toString()), desc: true);
                                                                        } else if (_model.isComing ==
                                                                            true) {
                                                                          return containerGamesRowList
                                                                              .where((e) => (e.isEnded == false) && (e.isCanceled == false) && (e.club == stackUsersRow?.club) && !_model.quitGames.contains(e.id) && !functions.isPastDateTime(e.date, functions.addMinutes(e.time?.time, 90)))
                                                                              .toList()
                                                                              .sortedList(keyOf: (e) => functions.combineDateAndTime(e.date!, e.time!.time.toString()), desc: true);
                                                                        } else {
                                                                          return containerGamesRowList
                                                                              .where((e) => (e.isCanceled == false) && (e.club == stackUsersRow?.club) && !_model.quitGames.contains(e.id))
                                                                              .toList()
                                                                              .sortedList(keyOf: (e) => functions.combineDateAndTime(e.date!, e.time!.time.toString()), desc: true);
                                                                        }
                                                                      }()
                                                                              .toList();

                                                                      return Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: List.generate(
                                                                            games.length,
                                                                            (gamesIndex) {
                                                                          final gamesItem =
                                                                              games[gamesIndex];
                                                                          return InkWell(
                                                                            splashColor:
                                                                                Colors.transparent,
                                                                            focusColor:
                                                                                Colors.transparent,
                                                                            hoverColor:
                                                                                Colors.transparent,
                                                                            highlightColor:
                                                                                Colors.transparent,
                                                                            onTap:
                                                                                () async {
                                                                              if (gamesItem.creator == stackUsersRow?.id) {
                                                                                if (gamesItem.isEnded == true) {
                                                                                  context.pushNamed(
                                                                                    GamePageEndedWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'game': serializeParam(
                                                                                        gamesItem,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                } else {
                                                                                  if (gamesItem.dateTimeEnd != null) {
                                                                                    context.pushNamed(
                                                                                      GameScoreWidget.routeName,
                                                                                      queryParameters: {
                                                                                        'game': serializeParam(
                                                                                          gamesItem,
                                                                                          ParamType.SupabaseRow,
                                                                                        ),
                                                                                      }.withoutNulls,
                                                                                    );
                                                                                  } else {
                                                                                    if (gamesItem.isStarted == true) {
                                                                                      context.pushNamed(
                                                                                        GamePageWidget.routeName,
                                                                                        queryParameters: {
                                                                                          'game': serializeParam(
                                                                                            gamesItem,
                                                                                            ParamType.SupabaseRow,
                                                                                          ),
                                                                                        }.withoutNulls,
                                                                                      );
                                                                                    } else {
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return GestureDetector(
                                                                                            onTap: () {
                                                                                              FocusScope.of(context).unfocus();
                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                            },
                                                                                            child: Padding(
                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                              child: GameInfoMyGameWidget(
                                                                                                game: gamesItem,
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() => _model.gameInfoMyGame = value));

                                                                                      if (_model.gameInfoMyGame == 'cancel') {
                                                                                        _model.isQuit = false;
                                                                                        _model.isCanceled = true;
                                                                                        safeSetState(() {});
                                                                                        _model.timerController.onStartTimer();
                                                                                      }
                                                                                    }
                                                                                  }
                                                                                }
                                                                              } else {
                                                                                if (gamesItem.isTraining == true) {
                                                                                  await showModalBottomSheet(
                                                                                    isScrollControlled: true,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    context: context,
                                                                                    builder: (context) {
                                                                                      return GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: GameInfoCoachWidget(
                                                                                            game: gamesItem,
                                                                                            me: stackUsersRow!,
                                                                                          ),
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                  ).then((value) => safeSetState(() {}));
                                                                                } else {
                                                                                  await showModalBottomSheet(
                                                                                    isScrollControlled: true,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    context: context,
                                                                                    builder: (context) {
                                                                                      return GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: GameInfoJoinedWidget(
                                                                                            game: gamesItem,
                                                                                          ),
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                  ).then((value) => safeSetState(() => _model.gameJoined = value));

                                                                                  if (_model.gameJoined == 'quit') {
                                                                                    _model.isQuit = true;
                                                                                    _model.isCanceled = false;
                                                                                    _model.addToQuitGames(gamesItem.id);
                                                                                    safeSetState(() {});
                                                                                    _model.timerController.onStartTimer();
                                                                                  }
                                                                                }
                                                                              }

                                                                              _model.refresh = false;
                                                                              safeSetState(() {});
                                                                              _model.refresh = true;
                                                                              safeSetState(() {});

                                                                              safeSetState(() {});
                                                                            },
                                                                            child:
                                                                                wrapWithModel(
                                                                              model: _model.gameModels.getModel(
                                                                                gamesItem.id.toString(),
                                                                                gamesIndex,
                                                                              ),
                                                                              updateCallback: () => safeSetState(() {}),
                                                                              updateOnChange: true,
                                                                              child: GameWidget(
                                                                                key: Key(
                                                                                  'Key2fg_${gamesItem.id.toString()}',
                                                                                ),
                                                                                game: gamesItem,
                                                                                index: gamesIndex,
                                                                                lastIndex: containerGamesRowList.where((e) => (e.isEnded == false) && (e.isCanceled == false) && (e.club == stackUsersRow?.club) && !_model.quitGames.contains(e.id) && !functions.isPastDateTime(e.date, functions.addMinutes(e.time?.time, 90))).toList().length - 1,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }),
                                                                      );
                                                                    },
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 16.0, 80.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context
                                  .pushNamed(CreateGameFirstWidget.routeName);
                            },
                            child: Container(
                              width: 48.0,
                              height: 48.0,
                              decoration: BoxDecoration(
                                color: Color(0xFF79AC2B),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 16.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Flexible(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context
                                          .pushNamed(HomePageWidget.routeName);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 2.0, 12.0, 2.0),
                                            child: Icon(
                                              FFIcons.ktennisRacket,
                                              color: Color(0xFF94969E),
                                              size: 20.0,
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 2.0, 0.0, 0.0),
                                            child: Text(
                                              'Главная',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily: 'Onest',
                                                    color: Color(0xFF94969E),
                                                    fontSize: 10.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Color(0xFF79AC2B),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 2.0, 12.0, 2.0),
                                            child: Icon(
                                              FFIcons.ktennis,
                                              color: Colors.white,
                                              size: 16.0,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 2.0, 0.0, 0.0),
                                          child: Text(
                                            'Игры',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'Onest',
                                                  color: Color(0xFF79AC2B),
                                                  fontSize: 10.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context
                                          .pushNamed(ShopPageWidget.routeName);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            FFIcons.kshop,
                                            color: Color(0xFF94969E),
                                            size: 20.0,
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 2.0, 0.0, 0.0),
                                            child: Text(
                                              'Магазин',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily: 'Onest',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    fontSize: 10.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context
                                          .pushNamed(ChatsPageWidget.routeName);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            FFIcons.kdialog,
                                            color: Color(0xFF94969E),
                                            size: 20.0,
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 2.0, 0.0, 0.0),
                                            child: Text(
                                              'Чаты',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily: 'Onest',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    fontSize: 10.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context.pushNamed(
                                          ProfilePageWidget.routeName);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            FFIcons.kuserCircle,
                                            color: Color(0xFF94969E),
                                            size: 20.0,
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 2.0, 0.0, 0.0),
                                            child: Text(
                                              'Профиль',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily: 'Onest',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    fontSize: 10.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (_model.isQuit == true)
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 30.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xFF22C55E),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 6.0, 12.0, 6.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(8.0, 0.0, 0.0, 0.0),
                                              child: Text(
                                                'Вы покинули игру',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.isQuit = false;
                                          _model.isCanceled = false;
                                          safeSetState(() {});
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
                      if (_model.isCanceled == true)
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 30.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xFF22C55E),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 6.0, 12.0, 6.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(8.0, 0.0, 0.0, 0.0),
                                              child: Text(
                                                'Ваша игра успешно отменена.\nУчастники будут оповещены.',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.isCanceled = false;
                                          _model.isQuit = false;
                                          safeSetState(() {});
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
                },
              ),
            ),
          ),
        ));
  }
}
