import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'game_score_ended_model.dart';
export 'game_score_ended_model.dart';

class GameScoreEndedWidget extends StatefulWidget {
  const GameScoreEndedWidget({
    super.key,
    required this.game,
  });

  final GamesRow? game;

  static String routeName = 'gameScoreEnded';
  static String routePath = 'gameScoreEnded';

  @override
  State<GameScoreEndedWidget> createState() => _GameScoreEndedWidgetState();
}

class _GameScoreEndedWidgetState extends State<GameScoreEndedWidget> {
  late GameScoreEndedModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GameScoreEndedModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.players = await GamePlayerTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'game',
          widget.game?.id,
        ),
      );
      _model.gamePlayers = _model.players!.toList().cast<GamePlayerRow>();
      safeSetState(() {});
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
    context.watch<FFAppState>();

    return Title(
        title: 'gameScoreEnded',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: SafeArea(
              top: true,
              child: StreamBuilder<List<GamePlayerRow>>(
                stream: _model.containerSupabaseStream ??= SupaFlow.client
                    .from("gamePlayer")
                    .stream(primaryKey: ['id'])
                    .eqOrNull(
                      'game',
                      widget.game?.id,
                    )
                    .map((list) =>
                        list.map((item) => GamePlayerRow(item)).toList()),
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
                  List<GamePlayerRow> containerGamePlayerRowList =
                      snapshot.data!;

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
                            Container(
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 16.0, 16.0, 80.0),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  12.0, 12.0, 12.0, 12.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'Счет игры',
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
                                              Text(
                                                'Подробности по сетам',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumIsCustom,
                                                    ),
                                              ),
                                            ].divide(SizedBox(height: 2.0)),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 260.0,
                                        child: Stack(
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 16.0, 0.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 120.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      12.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child: FutureBuilder<
                                                                    List<
                                                                        UsersRow>>(
                                                                  future: UsersTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'id',
                                                                      containerGamePlayerRowList
                                                                          .firstOrNull
                                                                          ?.player,
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              Color(0xFF070C13),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<UsersRow>
                                                                        containerUsersRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    final containerUsersRow = containerUsersRowList
                                                                            .isNotEmpty
                                                                        ? containerUsersRowList
                                                                            .first
                                                                        : null;

                                                                    return Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomLeft:
                                                                              Radius.circular(0.0),
                                                                          bottomRight:
                                                                              Radius.circular(0.0),
                                                                          topLeft:
                                                                              Radius.circular(0.0),
                                                                          topRight:
                                                                              Radius.circular(0.0),
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            12.0,
                                                                            0.0,
                                                                            12.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            wrapWithModel(
                                                                              model: _model.avatarModel1,
                                                                              updateCallback: () => safeSetState(() {}),
                                                                              child: AvatarWidget(
                                                                                user: containerUsersRow!,
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.user == currentUserUid ? 'Вы' : containerUsersRow.firstName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                            if ((containerUsersRow.user != currentUserUid) &&
                                                                                (containerUsersRow.lastName != null && containerUsersRow.lastName != ''))
                                                                              Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.lastName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: FutureBuilder<
                                                                    List<
                                                                        UsersRow>>(
                                                                  future: UsersTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'id',
                                                                      containerGamePlayerRowList
                                                                          .elementAtOrNull(
                                                                              1)
                                                                          ?.player,
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              Color(0xFF070C13),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<UsersRow>
                                                                        containerUsersRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    final containerUsersRow = containerUsersRowList
                                                                            .isNotEmpty
                                                                        ? containerUsersRowList
                                                                            .first
                                                                        : null;

                                                                    return Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomLeft:
                                                                              Radius.circular(0.0),
                                                                          bottomRight:
                                                                              Radius.circular(0.0),
                                                                          topLeft:
                                                                              Radius.circular(0.0),
                                                                          topRight:
                                                                              Radius.circular(0.0),
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            12.0,
                                                                            0.0,
                                                                            12.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            wrapWithModel(
                                                                              model: _model.avatarModel2,
                                                                              updateCallback: () => safeSetState(() {}),
                                                                              child: AvatarWidget(
                                                                                user: containerUsersRow!,
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.user == currentUserUid ? 'Вы' : containerUsersRow.firstName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                            if ((containerUsersRow.user != currentUserUid) &&
                                                                                (containerUsersRow.lastName != null && containerUsersRow.lastName != ''))
                                                                              Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.lastName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 120.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      12.0),
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        12.0,
                                                                        0.0),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                final sets =
                                                                    FFAppState()
                                                                        .sets
                                                                        .toList();

                                                                return Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: List
                                                                      .generate(
                                                                          sets.length,
                                                                          (setsIndex) {
                                                                    final setsItem =
                                                                        sets[
                                                                            setsIndex];
                                                                    return Container(
                                                                      width:
                                                                          32.0,
                                                                      height:
                                                                          32.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFFF7F7F7),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          getJsonField(
                                                                            functions.parseScore(setsItem),
                                                                            r'''$.first_score''',
                                                                          ).toString(),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Onest',
                                                                                color: getJsonField(
                                                                                          functions.parseScore(setsItem),
                                                                                          r'''$.first_isWin''',
                                                                                        ) !=
                                                                                        null
                                                                                    ? Color(0xFF79AC2B)
                                                                                    : Color(0xFF94969E),
                                                                                fontSize: 17.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w800,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }).divide(
                                                                      SizedBox(
                                                                          width:
                                                                              4.0)),
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 4.0, 0.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 120.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      12.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child: FutureBuilder<
                                                                    List<
                                                                        UsersRow>>(
                                                                  future: UsersTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'id',
                                                                      containerGamePlayerRowList
                                                                          .elementAtOrNull(
                                                                              2)
                                                                          ?.player,
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              Color(0xFF070C13),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<UsersRow>
                                                                        containerUsersRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    final containerUsersRow = containerUsersRowList
                                                                            .isNotEmpty
                                                                        ? containerUsersRowList
                                                                            .first
                                                                        : null;

                                                                    return Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomLeft:
                                                                              Radius.circular(0.0),
                                                                          bottomRight:
                                                                              Radius.circular(0.0),
                                                                          topLeft:
                                                                              Radius.circular(0.0),
                                                                          topRight:
                                                                              Radius.circular(0.0),
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            12.0,
                                                                            0.0,
                                                                            12.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            wrapWithModel(
                                                                              model: _model.avatarModel3,
                                                                              updateCallback: () => safeSetState(() {}),
                                                                              child: AvatarWidget(
                                                                                user: containerUsersRow!,
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.user == currentUserUid ? 'Вы' : containerUsersRow.firstName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                            if ((containerUsersRow.user != currentUserUid) &&
                                                                                (containerUsersRow.lastName != null && containerUsersRow.lastName != ''))
                                                                              Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.lastName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: FutureBuilder<
                                                                    List<
                                                                        UsersRow>>(
                                                                  future: UsersTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'id',
                                                                      containerGamePlayerRowList
                                                                          .elementAtOrNull(
                                                                              3)
                                                                          ?.player,
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              Color(0xFF070C13),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<UsersRow>
                                                                        containerUsersRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    final containerUsersRow = containerUsersRowList
                                                                            .isNotEmpty
                                                                        ? containerUsersRowList
                                                                            .first
                                                                        : null;

                                                                    return Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomLeft:
                                                                              Radius.circular(0.0),
                                                                          bottomRight:
                                                                              Radius.circular(0.0),
                                                                          topLeft:
                                                                              Radius.circular(0.0),
                                                                          topRight:
                                                                              Radius.circular(0.0),
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            12.0,
                                                                            0.0,
                                                                            12.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.center,
                                                                          children: [
                                                                            wrapWithModel(
                                                                              model: _model.avatarModel4,
                                                                              updateCallback: () => safeSetState(() {}),
                                                                              child: AvatarWidget(
                                                                                user: containerUsersRow!,
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.user == currentUserUid ? 'Вы' : containerUsersRow.firstName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                            if ((containerUsersRow.user == currentUserUid) &&
                                                                                (containerUsersRow.lastName != null && containerUsersRow.lastName != ''))
                                                                              Text(
                                                                                valueOrDefault<String>(
                                                                                  containerUsersRow.lastName,
                                                                                  '0',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      fontFamily: 'Onest',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 120.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          12.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        12.0,
                                                                        0.0),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                final sets =
                                                                    FFAppState()
                                                                        .sets
                                                                        .toList();

                                                                return Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: List
                                                                      .generate(
                                                                          sets.length,
                                                                          (setsIndex) {
                                                                    final setsItem =
                                                                        sets[
                                                                            setsIndex];
                                                                    return Container(
                                                                      width:
                                                                          32.0,
                                                                      height:
                                                                          32.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFFF7F7F7),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          getJsonField(
                                                                            functions.parseScore(setsItem),
                                                                            r'''$.second_score''',
                                                                          ).toString(),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Onest',
                                                                                color: getJsonField(
                                                                                          functions.parseScore(setsItem),
                                                                                          r'''$.second_isWin''',
                                                                                        ) !=
                                                                                        null
                                                                                    ? Color(0xFF79AC2B)
                                                                                    : Color(0xFF94969E),
                                                                                fontSize: 17.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w800,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }).divide(
                                                                      SizedBox(
                                                                          width:
                                                                              4.0)),
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            if ((((containerGamePlayerRowList
                                                                .elementAtOrNull(
                                                                    2)
                                                                ?.player ==
                                                            stackUsersRow
                                                                ?.id) ||
                                                        (containerGamePlayerRowList
                                                                .elementAtOrNull(
                                                                    3)
                                                                ?.player ==
                                                            stackUsersRow
                                                                ?.id)) &&
                                                    (functions
                                                            .getWinnerByTimeWins(
                                                                FFAppState()
                                                                    .sets
                                                                    .toList()) ==
                                                        2)) ||
                                                (((containerGamePlayerRowList
                                                                .firstOrNull
                                                                ?.player ==
                                                            stackUsersRow
                                                                ?.id) ||
                                                        (containerGamePlayerRowList
                                                                .elementAtOrNull(
                                                                    1)
                                                                ?.player ==
                                                            stackUsersRow
                                                                ?.id)) &&
                                                    (functions
                                                            .getWinnerByTimeWins(
                                                                FFAppState()
                                                                    .sets
                                                                    .toList()) ==
                                                        1)))
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    1.0, 0.0),
                                                child: Container(
                                                  width: 180.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: Image.asset(
                                                        'assets/images/5949g_.png',
                                                      ).image,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 4.0,
                                                                0.0, 4.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Icon(
                                                          FFIcons
                                                              .kmedalRibbonsStar,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          size: 16.0,
                                                        ),
                                                        Text(
                                                          'Победа',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'Onest',
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                fontSize: 11.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 4.0)),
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
                                      16.0, 16.0, 16.0, 16.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      await GamesTable().update(
                                        data: {
                                          'isEnded': true,
                                          'score': functions.formatSetList(
                                              FFAppState().sets.toList()),
                                        },
                                        matchingRows: (rows) => rows.eqOrNull(
                                          'id',
                                          widget.game?.id,
                                        ),
                                      );
                                      _model.users =
                                          await UsersTable().queryRows(
                                        queryFn: (q) => q.inFilterOrNull(
                                          'id',
                                          containerGamePlayerRowList
                                              .map((e) => e.player)
                                              .withoutNulls
                                              .toList(),
                                        ),
                                      );
                                      while (_model.gamePlayers.isNotEmpty) {
                                        await GamePlayerTable().update(
                                          data: {
                                            'isEnded': true,
                                            'isWinner': () {
                                              if (((containerGamePlayerRowList.firstOrNull?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id) ||
                                                      (containerGamePlayerRowList.elementAtOrNull(1)?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id)) &&
                                                  (functions.getWinnerByTimeWins(FFAppState().sets.toList()) ==
                                                      1)) {
                                                return true;
                                              } else if (((containerGamePlayerRowList
                                                              .elementAtOrNull(
                                                                  2)
                                                              ?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id) ||
                                                      (containerGamePlayerRowList
                                                              .elementAtOrNull(3)
                                                              ?.id ==
                                                          _model.gamePlayers.firstOrNull?.id)) &&
                                                  (functions.getWinnerByTimeWins(FFAppState().sets.toList()) == 2)) {
                                                return true;
                                              } else {
                                                return false;
                                              }
                                            }(),
                                            'myScore': (containerGamePlayerRowList
                                                            .firstOrNull?.id ==
                                                        _model.gamePlayers
                                                            .firstOrNull?.id) ||
                                                    (containerGamePlayerRowList
                                                            .elementAtOrNull(1)
                                                            ?.id ==
                                                        _model.gamePlayers
                                                            .firstOrNull?.id)
                                                ? functions
                                                    .getAverageScoreForTeam(
                                                        FFAppState()
                                                            .sets
                                                            .toList(),
                                                        1)
                                                : functions
                                                    .getAverageScoreForTeam(
                                                        FFAppState()
                                                            .sets
                                                            .toList(),
                                                        2),
                                            'opponentScore':
                                                (containerGamePlayerRowList
                                                                .firstOrNull
                                                                ?.id ==
                                                            _model
                                                                .gamePlayers
                                                                .firstOrNull
                                                                ?.id) ||
                                                        (containerGamePlayerRowList
                                                                .elementAtOrNull(
                                                                    1)
                                                                ?.id ==
                                                            _model
                                                                .gamePlayers
                                                                .firstOrNull
                                                                ?.id)
                                                    ? functions
                                                        .getAverageScoreForTeam(
                                                            FFAppState()
                                                                .sets
                                                                .toList(),
                                                            2)
                                                    : functions
                                                        .getAverageScoreForTeam(
                                                            FFAppState()
                                                                .sets
                                                                .toList(),
                                                            1),
                                            'score': functions.formatSetList(
                                                FFAppState().sets.toList()),
                                            'isCommented': _model.gamePlayers
                                                        .firstOrNull?.player ==
                                                    widget.game?.creator
                                                ? true
                                                : false,
                                            'isEndDateTime':
                                                supaSerialize<DateTime>(
                                                    getCurrentTimestamp),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'id',
                                            _model.gamePlayers.firstOrNull?.id,
                                          ),
                                        );
                                        await UsersTable().update(
                                          data: {
                                            'XP': () {
                                              if (((containerGamePlayerRowList.firstOrNull?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id) ||
                                                      (containerGamePlayerRowList.elementAtOrNull(1)?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id)) &&
                                                  (functions.getWinnerByTimeWins(FFAppState().sets.toList()) ==
                                                      1)) {
                                                return (_model.users!
                                                        .where((e) =>
                                                            e.id ==
                                                            _model
                                                                .gamePlayers
                                                                .firstOrNull
                                                                ?.player)
                                                        .toList()
                                                        .firstOrNull!
                                                        .xp +
                                                    50);
                                              } else if (((containerGamePlayerRowList
                                                              .elementAtOrNull(
                                                                  2)
                                                              ?.id ==
                                                          _model
                                                              .gamePlayers
                                                              .firstOrNull
                                                              ?.id) ||
                                                      (containerGamePlayerRowList
                                                              .elementAtOrNull(3)
                                                              ?.id ==
                                                          _model.gamePlayers.firstOrNull?.id)) &&
                                                  (functions.getWinnerByTimeWins(FFAppState().sets.toList()) == 2)) {
                                                return (_model.users!
                                                        .where((e) =>
                                                            e.id ==
                                                            _model
                                                                .gamePlayers
                                                                .firstOrNull
                                                                ?.player)
                                                        .toList()
                                                        .firstOrNull!
                                                        .xp +
                                                    50);
                                              } else {
                                                return (_model.users
                                                            ?.where((e) =>
                                                                e.id ==
                                                                _model
                                                                    .gamePlayers
                                                                    .firstOrNull
                                                                    ?.player)
                                                            .toList()
                                                            .firstOrNull
                                                            ?.xp ==
                                                        0
                                                    ? 0
                                                    : valueOrDefault<int>(
                                                        _model.users!
                                                                .where((e) =>
                                                                    e.id ==
                                                                    _model
                                                                        .gamePlayers
                                                                        .firstOrNull
                                                                        ?.player)
                                                                .toList()
                                                                .firstOrNull!
                                                                .xp -
                                                            50,
                                                        0,
                                                      ));
                                              }
                                            }(),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'id',
                                            _model.gamePlayers.firstOrNull
                                                ?.player,
                                          ),
                                        );
                                        await ActivityTable().insert({
                                          'isGame': widget.game?.id,
                                          'user': _model
                                              .gamePlayers.firstOrNull?.player,
                                        });
                                        if (_model.users
                                                ?.where((e) =>
                                                    e.id ==
                                                    _model.gamePlayers
                                                        .firstOrNull?.player)
                                                .toList()
                                                .firstOrNull
                                                ?.isScoreConfirmationNotifications ==
                                            true) {
                                          _model.apiResultyhu =
                                              await SendGameEndNotificationCall
                                                  .call(
                                            telegramId: _model.users
                                                ?.where((e) =>
                                                    e.id ==
                                                    _model.gamePlayers
                                                        .firstOrNull?.player)
                                                .toList()
                                                .firstOrNull
                                                ?.telegramId,
                                          );
                                        }
                                        _model.removeAtIndexFromGamePlayers(0);
                                        safeSetState(() {});
                                      }

                                      context.goNamed(HomePageWidget.routeName);

                                      safeSetState(() {});
                                    },
                                    text: 'Завершить игру',
                                    icon: Icon(
                                      Icons.check_circle_outline,
                                      size: 16.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Onest',
                                            color: Colors.white,
                                            fontSize: 15.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ));
  }
}
