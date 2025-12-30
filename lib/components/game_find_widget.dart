import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'game_find_model.dart';
export 'game_find_model.dart';

class GameFindWidget extends StatefulWidget {
  const GameFindWidget({
    super.key,
    required this.game,
    required this.index,
    required this.lastIndex,
    required this.me,
  });

  final GamesRow? game;
  final int? index;
  final int? lastIndex;
  final UsersRow? me;

  @override
  State<GameFindWidget> createState() => _GameFindWidgetState();
}

class _GameFindWidgetState extends State<GameFindWidget> {
  late GameFindModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GameFindModel());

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
              List<UsersRow> creatorUsersRowList = snapshot.data!;

              final creatorUsersRow = creatorUsersRowList.isNotEmpty
                  ? creatorUsersRowList.first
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
                                            color: containerGamePlayerRowList
                                                        .length ==
                                                    4
                                                ? Color(0xFFC9CACF)
                                                : Color(0xFF1A1F16),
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
                                              color: containerGamePlayerRowList
                                                          .length ==
                                                      4
                                                  ? Color(0xFFC9CACF)
                                                  : FlutterFlowTheme.of(context)
                                                      .secondaryText,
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
                                    if ((containerGamePlayerRowList.length <
                                            3) &&
                                        !(containerGameRequestsRowList
                                            .where((e) =>
                                                e.userRequest == widget.me?.id)
                                            .toList()
                                            .isNotEmpty))
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0x1F044184),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 4.0, 8.0, 4.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                FFIcons.kusersGroupTwoRounded,
                                                color: Color(0xFF044184),
                                                size: 12.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        4.0, 0.0, 0.0, 0.0),
                                                child: Text(
                                                  'Набор игроков',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        color:
                                                            Color(0xFF044184),
                                                        fontSize: 11.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if ((containerGamePlayerRowList.length ==
                                            3) &&
                                        !(containerGameRequestsRowList
                                            .where((e) =>
                                                e.userRequest == widget.me?.id)
                                            .toList()
                                            .isNotEmpty))
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0x1FF59E0B),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 4.0, 8.0, 4.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                FFIcons.kusersGroupRounded,
                                                color: Color(0xFFF59E0B),
                                                size: 12.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        4.0, 0.0, 0.0, 0.0),
                                                child: Text(
                                                  'Почти набрано',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        color:
                                                            Color(0xFFF59E0B),
                                                        fontSize: 11.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if (containerGamePlayerRowList.length == 4)
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0x1FEF4444),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 4.0, 8.0, 4.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                FFIcons.kdangerCircle,
                                                color: Color(0xFFEF4444),
                                                size: 12.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        4.0, 0.0, 0.0, 0.0),
                                                child: Text(
                                                  'Мест нет',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        color:
                                                            Color(0xFFEF4444),
                                                        fontSize: 11.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if ((containerGameRequestsRowList
                                            .where((e) =>
                                                e.userRequest == widget.me?.id)
                                            .toList()
                                            .isNotEmpty) &&
                                        (containerGamePlayerRowList.length < 4))
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0x1F79AC2B),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 4.0, 8.0, 4.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: 8.0,
                                                height: 8.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF79AC2B),
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        4.0, 0.0, 0.0, 0.0),
                                                child: Text(
                                                  'Заявка подана',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Onest',
                                                        color:
                                                            Color(0xFF79AC2B),
                                                        fontSize: 11.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                            Text(
                              'Корт №${widget.game?.courtNumber?.toString()} • Уровень ${widget.game?.level} • ${creatorUsersRow?.user == currentUserUid ? 'Ваша игра' : 'Организатор: ${'${creatorUsersRow?.firstName} ${creatorUsersRow?.lastName}'}'}',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .bodyMediumFamily,
                                    color:
                                        containerGamePlayerRowList.length == 4
                                            ? Color(0xFFC9CACF)
                                            : FlutterFlowTheme.of(context)
                                                .secondaryText,
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .bodyMediumIsCustom,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Builder(
                                  builder: (context) {
                                    final players = containerGamePlayerRowList
                                        .sortedList(
                                            keyOf: (e) => e.createdAt,
                                            desc: true)
                                        .map((e) => e.player)
                                        .withoutNulls
                                        .toList();

                                    return Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(players.length,
                                          (playersIndex) {
                                        final playersItem =
                                            players[playersIndex];
                                        return FutureBuilder<List<UsersRow>>(
                                          future: UsersTable().querySingleRow(
                                            queryFn: (q) => q.eqOrNull(
                                              'id',
                                              playersItem,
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
                                        color:
                                            containerGamePlayerRowList.length ==
                                                    4
                                                ? Color(0xFFC9CACF)
                                                : Color(0xFF1A1F16),
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Уровень ${widget.game?.levelDigitals}',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color:
                                            containerGamePlayerRowList.length ==
                                                    4
                                                ? Color(0xFFC9CACF)
                                                : FlutterFlowTheme.of(context)
                                                    .secondaryText,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Стоимость участия: ',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMediumFamily,
                                              color: containerGamePlayerRowList
                                                          .length ==
                                                      4
                                                  ? Color(0xFFC9CACF)
                                                  : FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .bodyMediumIsCustom,
                                            ),
                                      ),
                                      TextSpan(
                                        text: widget.game!.isSplitPrice!
                                            ? '${functions.formatDouble((widget.game!.price!) / 4)} ₽'
                                            : 'Бесплатно',
                                        style: TextStyle(
                                          fontFamily: 'Onest',
                                          color: () {
                                            if (containerGamePlayerRowList
                                                    .length ==
                                                4) {
                                              return Color(0xFFC9CACF);
                                            } else if (widget
                                                .game!.isSplitPrice!) {
                                              return Color(0xFF79AC2B);
                                            } else {
                                              return Color(0xFF22C55E);
                                            }
                                          }(),
                                          fontWeight: FontWeight.bold,
                                          fontSize: widget.game!.isSplitPrice!
                                              ? 15.0
                                              : 13.0,
                                        ),
                                      )
                                    ],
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
                                ),
                              ],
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
