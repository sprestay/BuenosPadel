import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/shop/qr_code_game/qr_code_game_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'game_model.dart';
export 'game_model.dart';

class GameWidget extends StatefulWidget {
  const GameWidget({
    super.key,
    required this.game,
    required this.index,
    required this.lastIndex,
  });

  final GamesRow? game;
  final int? index;
  final int? lastIndex;

  @override
  State<GameWidget> createState() => _GameWidgetState();
}

class _GameWidgetState extends State<GameWidget> {
  late GameModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GameModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<GamePlayerRow>>(
      stream: _model.containerSupabaseStream1 ??= SupaFlow.client
          .from("gamePlayer")
          .stream(primaryKey: ['id'])
          .eqOrNull(
            'game',
            widget.game?.id,
          )
          .map((list) => list.map((item) => GamePlayerRow(item)).toList()),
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
          decoration: BoxDecoration(),
          child: FutureBuilder<List<UsersRow>>(
            future: UsersTable().querySingleRow(
              queryFn: (q) => q.eqOrNull(
                'id',
                widget.game?.creator,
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
              List<UsersRow> containerUsersRowList = snapshot.data!;

              final containerUsersRow = containerUsersRowList.isNotEmpty
                  ? containerUsersRowList.first
                  : null;

              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(valueOrDefault<double>(
                      widget.index == widget.lastIndex ? 12.0 : 0.0,
                      0.0,
                    )),
                    bottomRight: Radius.circular(valueOrDefault<double>(
                      widget.index == widget.lastIndex ? 12.0 : 0.0,
                      0.0,
                    )),
                    topLeft: Radius.circular(valueOrDefault<double>(
                      widget.index == 0 ? 12.0 : 0.0,
                      0.0,
                    )),
                    topRight: Radius.circular(valueOrDefault<double>(
                      widget.index == 0 ? 12.0 : 0.0,
                      0.0,
                    )),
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
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 12.0, 12.0, 12.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      dateTimeFormat(
                                        "Hm",
                                        widget.game!.time!.time,
                                        locale: FFLocalizations.of(context)
                                            .languageCode,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Onest',
                                            fontSize: 15.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          4.0, 0.0, 0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          functions.formatDateTimeNew(
                                              widget.game?.date),
                                          '0',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMediumFamily,
                                              color: Color(0xFF94969E),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .bodyMediumIsCustom,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                Stack(
                                  children: [
                                    if ((widget.game?.isEnded == false) &&
                                        (widget.game?.isStarted == false))
                                      Stack(
                                        children: [
                                          if ((containerUsersRow?.user !=
                                                  currentUserUid) &&
                                              (widget.game?.isTraining ==
                                                  false))
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0x1F044184),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 4.0, 8.0, 4.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 8.0,
                                                      height: 8.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFF044184),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  4.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Я участник',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              color: Color(
                                                                  0xFF044184),
                                                              fontSize: 11.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          if ((containerUsersRow?.user ==
                                                  currentUserUid) &&
                                              (widget.game?.isTraining ==
                                                  false))
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0x1F79AC2B),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 4.0, 8.0, 4.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 8.0,
                                                      height: 8.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFF79AC2B),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  4.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Моя игра',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              color: Color(
                                                                  0xFF79AC2B),
                                                              fontSize: 11.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          if (widget.game?.isTraining == true)
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0x1E6B35FF),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 4.0, 8.0, 4.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 8.0,
                                                      height: 8.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFF6B35FF),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  4.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Тренировка',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              color: Color(
                                                                  0xFF6B35FF),
                                                              fontSize: 11.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    if ((widget.game?.isEnded == true) ||
                                        (widget.game?.isStarted == true))
                                      Stack(
                                        children: [
                                          if ((widget.game?.isStarted ==
                                                  true) &&
                                              (widget.game?.isEnded == false))
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0x1F044184),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 4.0, 8.0, 4.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 8.0,
                                                      height: 8.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFF044184),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  4.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Игра начата',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              color: Color(
                                                                  0xFF044184),
                                                              fontSize: 11.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          if (widget.game?.isEnded == true)
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0x1F79AC2B),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 4.0, 8.0, 4.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 8.0,
                                                      height: 8.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFF79AC2B),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  4.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Игра завершена',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Onest',
                                                              color: Color(
                                                                  0xFF79AC2B),
                                                              fontSize: 11.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                  ],
                                ),
                              ],
                            ),
                            Stack(
                              children: [
                                if (widget.game?.isTraining == false)
                                  Text(
                                    'Корт №${widget.game?.courtNumber?.toString()} • Уровень ${valueOrDefault<String>(
                                      widget.game?.level,
                                      'Тренировка',
                                    )} • ${containerUsersRow?.user == currentUserUid ? 'Ваша игра' : 'Организатор: ${'${containerUsersRow?.firstName} ${containerUsersRow?.lastName}'}'}',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: Color(0xFF94969E),
                                          fontSize: 13.0,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                  ),
                                if (widget.game?.isTrainer != null)
                                  FutureBuilder<List<UsersRow>>(
                                    future: UsersTable().querySingleRow(
                                      queryFn: (q) => q.eqOrNull(
                                        'id',
                                        widget.game?.isTrainer,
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
                                      List<UsersRow> textUsersRowList =
                                          snapshot.data!;

                                      final textUsersRow =
                                          textUsersRowList.isNotEmpty
                                              ? textUsersRowList.first
                                              : null;

                                      return Text(
                                        'Корт №${widget.game?.courtNumber?.toString()} • Тренировка с ${textUsersRow?.firstName} ${textUsersRow?.lastName}',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMediumFamily,
                                              color: Color(0xFF94969E),
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .bodyMediumIsCustom,
                                            ),
                                      );
                                    },
                                  ),
                              ],
                            ),
                            if ((functions.hoursUntil(widget.game?.date,
                                        widget.game?.time?.time) <=
                                    2) &&
                                (functions.hoursUntil(widget.game?.date,
                                        widget.game?.time?.time) >=
                                    0) &&
                                (widget.game?.isEnded == false) &&
                                (widget.game?.isStarted == false))
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).accent1,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      8.0, 4.0, 8.0, 4.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.clock,
                                        color: Color(0xFF79AC2B),
                                        size: 12.0,
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            4.0, 0.0, 0.0, 0.0),
                                        child: Text(
                                          '${functions.timeUntilGame(widget.game?.date, widget.game?.time?.time)}',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'Onest',
                                                color: Color(0xFF79AC2B),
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
                            if ((containerUsersRow?.user == currentUserUid) &&
                                (widget.game?.isTraining == false) &&
                                (containerGameRequestsRowList.isNotEmpty) &&
                                (containerGamePlayerRowList.length != 4) &&
                                (widget.game?.isEnded == false) &&
                                (widget.game?.isStarted == false))
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0x1FF59E0B),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      8.0, 4.0, 8.0, 4.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.offline_bolt_outlined,
                                        color: Color(0xFFF59E0B),
                                        size: 16.0,
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            4.0, 0.0, 0.0, 0.0),
                                        child: Text(
                                          '${containerGameRequestsRowList.length.toString()} новые заявки',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'Onest',
                                                color: Color(0xFFF59E0B),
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
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                StreamBuilder<List<GamePlayerRow>>(
                                  stream: _model.rowSupabaseStream ??= SupaFlow
                                      .client
                                      .from("gamePlayer")
                                      .stream(primaryKey: ['id'])
                                      .eqOrNull(
                                        'game',
                                        widget.game?.id,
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
                                    List<GamePlayerRow> rowGamePlayerRowList =
                                        snapshot.data!;

                                    return Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(
                                          rowGamePlayerRowList.length,
                                          (rowIndex) {
                                        final rowGamePlayerRow =
                                            rowGamePlayerRowList[rowIndex];
                                        return FutureBuilder<List<UsersRow>>(
                                          future: UsersTable().querySingleRow(
                                            queryFn: (q) => q.eqOrNull(
                                              'id',
                                              rowGamePlayerRow.player,
                                            ),
                                          ),
                                          builder: (context, snapshot) {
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
                                                      Color(0xFF070C13),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<UsersRow>
                                                circleImageUsersRowList =
                                                snapshot.data!;

                                            final circleImageUsersRow =
                                                circleImageUsersRowList
                                                        .isNotEmpty
                                                    ? circleImageUsersRowList
                                                        .first
                                                    : null;

                                            return Container(
                                              width: 24.0,
                                              height: 24.0,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                              ),
                                              child: Image.network(
                                                circleImageUsersRow!.avatarUrl!,
                                                fit: BoxFit.cover,
                                              ),
                                            );
                                          },
                                        );
                                      }),
                                    );
                                  },
                                ),
                                Text(
                                  widget.game?.isTraining == true
                                      ? 'Персональная'
                                      : '${containerGamePlayerRowList.length.toString()}/4 игрока',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Onest',
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                            Flexible(
                              flex: 224,
                              child: FFButtonWidget(
                                onPressed: () async {
                                  _model.purchase =
                                      await PurchasesTable().queryRows(
                                    queryFn: (q) => q.eqOrNull(
                                      'isGame',
                                      widget.game?.id,
                                    ),
                                  );
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: QrCodeGameWidget(
                                          game: widget.game!,
                                          purchase:
                                              _model.purchase!.firstOrNull!,
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));

                                  safeSetState(() {});
                                },
                                text: 'Показать QR-код',
                                icon: Icon(
                                  Icons.qr_code_sharp,
                                  size: 15.0,
                                ),
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 36.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0x1E79AC2B),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Onest',
                                        color: Color(0xFF79AC2B),
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 8.0)),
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
    );
  }
}
