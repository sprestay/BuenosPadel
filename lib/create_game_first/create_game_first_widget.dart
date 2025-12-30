import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'create_game_first_model.dart';
export 'create_game_first_model.dart';

class CreateGameFirstWidget extends StatefulWidget {
  const CreateGameFirstWidget({super.key});

  static String routeName = 'createGameFirst';
  static String routePath = 'createGameFirst';

  @override
  State<CreateGameFirstWidget> createState() => _CreateGameFirstWidgetState();
}

class _CreateGameFirstWidgetState extends State<CreateGameFirstWidget> {
  late CreateGameFirstModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateGameFirstModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.day = functions.getNext14Dates().firstOrNull;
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
    return Title(
        title: 'createGameFirst',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: SafeArea(
              top: true,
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
                  List<UsersRow> containerUsersRowList = snapshot.data!;

                  final containerUsersRow = containerUsersRowList.isNotEmpty
                      ? containerUsersRowList.first
                      : null;

                  return Container(
                    decoration: BoxDecoration(),
                    child: StreamBuilder<List<CourtRow>>(
                      stream: _model.containerSupabaseStream ??= SupaFlow.client
                          .from("court")
                          .stream(primaryKey: ['id'])
                          .eqOrNull(
                            'club',
                            containerUsersRow?.club,
                          )
                          .map((list) =>
                              list.map((item) => CourtRow(item)).toList()),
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
                        List<CourtRow> containerCourtRowList = snapshot.data!;

                        return Container(
                          decoration: BoxDecoration(),
                          child: FutureBuilder<List<GamesRow>>(
                            future: GamesTable().queryRows(
                              queryFn: (q) => q
                                  .eqOrNull(
                                    'club',
                                    containerUsersRow?.club,
                                  )
                                  .gteOrNull(
                                    'date',
                                    supaSerialize<DateTime>(
                                        functions.getTodayRange().start),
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
                              List<GamesRow> containerGamesRowList =
                                  snapshot.data!;

                              return Container(
                                decoration: BoxDecoration(),
                                child: FutureBuilder<List<CourtReservesRow>>(
                                  future: CourtReservesTable().queryRows(
                                    queryFn: (q) => q
                                        .eqOrNull(
                                          'club',
                                          containerUsersRow?.club,
                                        )
                                        .gteOrNull(
                                          'date',
                                          supaSerialize<DateTime>(
                                              functions.getTodayRange().start),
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
                                    List<CourtReservesRow>
                                        containerCourtReservesRowList =
                                        snapshot.data!;

                                    return Container(
                                      decoration: BoxDecoration(),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 16.0, 16.0, 16.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Flexible(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  16.0),
                                                      child: InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          context.safePop();
                                                        },
                                                        child: Container(
                                                          width: 40.0,
                                                          height: 40.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFFF7F7F7),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Icon(
                                                              Icons
                                                                  .arrow_back_ios_new,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                              size: 24.0,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 16.0),
                                                    child: Text(
                                                      'Создать игру',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily: 'Onest',
                                                            fontSize: 17.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                          ),
                                                    ),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Container(
                                                        width: 24.0,
                                                        height: 24.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF044184),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            '1',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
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
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 4.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFFF7F7F7),
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 24.0,
                                                        height: 24.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF7F7F7),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            '2',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'Onest',
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      13.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 4.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFFF7F7F7),
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 24.0,
                                                        height: 24.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF7F7F7),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            '3',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'Onest',
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      13.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height: 4.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFFF7F7F7),
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 24.0,
                                                        height: 24.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF7F7F7),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            '4',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'Onest',
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  fontSize:
                                                                      13.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 2.0)),
                                                  ),
                                                  Flexible(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  16.0),
                                                      child:
                                                          SingleChildScrollView(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          16.0,
                                                                          0.0,
                                                                          4.0),
                                                              child: Text(
                                                                'Когда играем?',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'Onest',
                                                                      fontSize:
                                                                          24.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w800,
                                                                    ),
                                                              ),
                                                            ),
                                                            Text(
                                                              'Выберите удобное время из доступных слотов',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    color: Color(
                                                                        0xFF94969E),
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          8.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Builder(
                                                                builder:
                                                                    (context) {
                                                                  final dates =
                                                                      functions
                                                                          .getNext14Dates()
                                                                          .take(
                                                                              2)
                                                                          .toList();

                                                                  return SingleChildScrollView(
                                                                    scrollDirection:
                                                                        Axis.horizontal,
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children: List.generate(
                                                                          dates
                                                                              .length,
                                                                          (datesIndex) {
                                                                        final datesItem =
                                                                            dates[datesIndex];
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
                                                                            _model.dateTime =
                                                                                null;
                                                                            _model.day =
                                                                                datesItem;
                                                                            safeSetState(() {});
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                48.0,
                                                                            height:
                                                                                58.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: datesItem == _model.day ? Color(0x1479AC2B) : Color(0xFFF7F7F7),
                                                                              borderRadius: BorderRadius.circular(12.0),
                                                                              border: Border.all(
                                                                                color: datesItem == _model.day ? Color(0xFF79AC2B) : Color(0xFFF7F7F7),
                                                                              ),
                                                                            ),
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.min,
                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                              children: [
                                                                                Align(
                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                  child: Text(
                                                                                    getJsonField(
                                                                                      functions.getWeekdayAndDayJson(datesItem),
                                                                                      r'''$.weekday''',
                                                                                    ).toString(),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: 'Onest',
                                                                                          color: datesItem == _model.day ? Color(0xFF79AC2B) : Color(0xFF94969E),
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.bold,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                                Align(
                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                                    child: Text(
                                                                                      getJsonField(
                                                                                        functions.getWeekdayAndDayJson(datesItem),
                                                                                        r'''$.day''',
                                                                                      ).toString(),
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: 'Onest',
                                                                                            color: datesItem == _model.day ? Color(0xFF79AC2B) : FlutterFlowTheme.of(context).primaryText,
                                                                                            fontSize: 15.0,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.bold,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }).divide(SizedBox(
                                                                          width:
                                                                              4.0)),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                            Builder(
                                                              builder:
                                                                  (context) {
                                                                final slots = functions
                                                                    .getUniqueGroups(functions
                                                                        .getAvailableCourtSlots(
                                                                            containerCourtRowList.toList(),
                                                                            containerGamesRowList.toList(),
                                                                            containerCourtReservesRowList.toList(),
                                                                            _model.day!)
                                                                        .toList())
                                                                    .toList();

                                                                return Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 600.0,
                                                                  child: Stack(
                                                                    children: [
                                                                      Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            40.0),
                                                                        child: PageView
                                                                            .builder(
                                                                          controller: _model.pageViewController ??=
                                                                              PageController(initialPage: max(0, min(0, slots.length - 1))),
                                                                          scrollDirection:
                                                                              Axis.horizontal,
                                                                          itemCount:
                                                                              slots.length,
                                                                          itemBuilder:
                                                                              (context, slotsIndex) {
                                                                            final slotsItem =
                                                                                slots[slotsIndex];
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                                                                              child: Builder(
                                                                                builder: (context) {
                                                                                  final times = functions
                                                                                      .getAvailableCourtSlots(containerCourtRowList.toList(), containerGamesRowList.toList(), containerCourtReservesRowList.toList(), _model.day!)
                                                                                      .where((e) =>
                                                                                          getJsonField(
                                                                                            e,
                                                                                            r'''$.group''',
                                                                                          ) ==
                                                                                          getJsonField(
                                                                                            slotsItem,
                                                                                            r'''$.group''',
                                                                                          ))
                                                                                      .toList();

                                                                                  return GridView.builder(
                                                                                    padding: EdgeInsets.zero,
                                                                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                                                                      crossAxisCount: 2,
                                                                                      crossAxisSpacing: 4.0,
                                                                                      mainAxisSpacing: 4.0,
                                                                                      childAspectRatio: 1.0,
                                                                                    ),
                                                                                    primary: false,
                                                                                    shrinkWrap: true,
                                                                                    scrollDirection: Axis.vertical,
                                                                                    itemCount: times.length,
                                                                                    itemBuilder: (context, timesIndex) {
                                                                                      final timesItem = times[timesIndex];
                                                                                      return FutureBuilder<List<CourtRow>>(
                                                                                        future: CourtTable().querySingleRow(
                                                                                          queryFn: (q) => q.eqOrNull(
                                                                                            'id',
                                                                                            getJsonField(
                                                                                              timesItem,
                                                                                              r'''$.courtId''',
                                                                                            ),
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
                                                                                          List<CourtRow> containerCourtRowList = snapshot.data!;

                                                                                          final containerCourtRow = containerCourtRowList.isNotEmpty ? containerCourtRowList.first : null;

                                                                                          return InkWell(
                                                                                            splashColor: Colors.transparent,
                                                                                            focusColor: Colors.transparent,
                                                                                            hoverColor: Colors.transparent,
                                                                                            highlightColor: Colors.transparent,
                                                                                            onTap: () async {
                                                                                              _model.dateTime = functions.parseTimeToDateTime(
                                                                                                  getJsonField(
                                                                                                    timesItem,
                                                                                                    r'''$.time''',
                                                                                                  ).toString(),
                                                                                                  _model.day);
                                                                                              _model.court = containerCourtRow;
                                                                                              safeSetState(() {});
                                                                                            },
                                                                                            child: Container(
                                                                                              width: double.infinity,
                                                                                              decoration: BoxDecoration(
                                                                                                color: (_model.court?.id == containerCourtRow?.id) &&
                                                                                                        (functions.parseTimeToDateTime(
                                                                                                                getJsonField(
                                                                                                                  timesItem,
                                                                                                                  r'''$.time''',
                                                                                                                ).toString(),
                                                                                                                _model.day) ==
                                                                                                            _model.dateTime)
                                                                                                    ? Color(0xFF79AC2B)
                                                                                                    : Color(0xFFF7F7F7),
                                                                                                borderRadius: BorderRadius.only(
                                                                                                  bottomLeft: Radius.circular(valueOrDefault<double>(
                                                                                                    ((_model.court?.id == containerCourtRow?.id) &&
                                                                                                                (functions.parseTimeToDateTime(
                                                                                                                        getJsonField(
                                                                                                                          timesItem,
                                                                                                                          r'''$.time''',
                                                                                                                        ).toString(),
                                                                                                                        _model.day) ==
                                                                                                                    _model.dateTime)
                                                                                                            ? 12
                                                                                                            : 0)
                                                                                                        .toDouble(),
                                                                                                    0.0,
                                                                                                  )),
                                                                                                  bottomRight: Radius.circular(valueOrDefault<double>(
                                                                                                    ((_model.court?.id == containerCourtRow?.id) &&
                                                                                                                (functions.parseTimeToDateTime(
                                                                                                                        getJsonField(
                                                                                                                          timesItem,
                                                                                                                          r'''$.time''',
                                                                                                                        ).toString(),
                                                                                                                        _model.day) ==
                                                                                                                    _model.dateTime)
                                                                                                            ? 12
                                                                                                            : 0)
                                                                                                        .toDouble(),
                                                                                                    0.0,
                                                                                                  )),
                                                                                                  topLeft: Radius.circular(valueOrDefault<double>(
                                                                                                    ((_model.court?.id == containerCourtRow?.id) &&
                                                                                                                (functions.parseTimeToDateTime(
                                                                                                                        getJsonField(
                                                                                                                          timesItem,
                                                                                                                          r'''$.time''',
                                                                                                                        ).toString(),
                                                                                                                        _model.day) ==
                                                                                                                    _model.dateTime)
                                                                                                            ? 12
                                                                                                            : 0)
                                                                                                        .toDouble(),
                                                                                                    0.0,
                                                                                                  )),
                                                                                                  topRight: Radius.circular(valueOrDefault<double>(
                                                                                                    ((_model.court?.id == containerCourtRow?.id) &&
                                                                                                                (functions.parseTimeToDateTime(
                                                                                                                        getJsonField(
                                                                                                                          timesItem,
                                                                                                                          r'''$.time''',
                                                                                                                        ).toString(),
                                                                                                                        _model.day) ==
                                                                                                                    _model.dateTime)
                                                                                                            ? 12
                                                                                                            : 0)
                                                                                                        .toDouble(),
                                                                                                    0.0,
                                                                                                  )),
                                                                                                ),
                                                                                              ),
                                                                                              child: Column(
                                                                                                mainAxisSize: MainAxisSize.min,
                                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                                children: [
                                                                                                  Text(
                                                                                                    getJsonField(
                                                                                                      timesItem,
                                                                                                      r'''$.time''',
                                                                                                    ).toString(),
                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                          fontFamily: 'Onest',
                                                                                                          color: (_model.court?.id == containerCourtRow?.id) &&
                                                                                                                  (functions.parseTimeToDateTime(
                                                                                                                          getJsonField(
                                                                                                                            timesItem,
                                                                                                                            r'''$.time''',
                                                                                                                          ).toString(),
                                                                                                                          _model.day) ==
                                                                                                                      _model.dateTime)
                                                                                                              ? FlutterFlowTheme.of(context).secondaryBackground
                                                                                                              : FlutterFlowTheme.of(context).primaryText,
                                                                                                          fontSize: 17.0,
                                                                                                          letterSpacing: 0.0,
                                                                                                          fontWeight: FontWeight.w800,
                                                                                                        ),
                                                                                                  ),
                                                                                                  Text(
                                                                                                    'Корт №${containerCourtRow?.number?.toString()}',
                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                          color: (_model.court?.id == containerCourtRow?.id) &&
                                                                                                                  (functions.parseTimeToDateTime(
                                                                                                                          getJsonField(
                                                                                                                            timesItem,
                                                                                                                            r'''$.time''',
                                                                                                                          ).toString(),
                                                                                                                          _model.day) ==
                                                                                                                      _model.dateTime)
                                                                                                              ? FlutterFlowTheme.of(context).secondaryBackground
                                                                                                              : FlutterFlowTheme.of(context).secondaryText,
                                                                                                          fontSize: 15.0,
                                                                                                          letterSpacing: 0.0,
                                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                        ),
                                                                                                  ),
                                                                                                  Text(
                                                                                                    '${functions.formatDouble(containerCourtRow?.price)} ₽',
                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                          color: (_model.court?.id == containerCourtRow?.id) &&
                                                                                                                  (functions.parseTimeToDateTime(
                                                                                                                          getJsonField(
                                                                                                                            timesItem,
                                                                                                                            r'''$.time''',
                                                                                                                          ).toString(),
                                                                                                                          _model.day) ==
                                                                                                                      _model.dateTime)
                                                                                                              ? FlutterFlowTheme.of(context).secondaryBackground
                                                                                                              : FlutterFlowTheme.of(context).primary,
                                                                                                          fontSize: 15.0,
                                                                                                          letterSpacing: 0.0,
                                                                                                          fontWeight: FontWeight.bold,
                                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                        ),
                                                                                                  ),
                                                                                                ].divide(SizedBox(height: 4.0)),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      );
                                                                                    },
                                                                                  );
                                                                                },
                                                                              ),
                                                                            );
                                                                          },
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            1.0),
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              16.0),
                                                                          child:
                                                                              smooth_page_indicator.SmoothPageIndicator(
                                                                            controller: _model.pageViewController ??=
                                                                                PageController(initialPage: max(0, min(0, slots.length - 1))),
                                                                            count:
                                                                                slots.length,
                                                                            axisDirection:
                                                                                Axis.horizontal,
                                                                            onDotClicked:
                                                                                (i) async {
                                                                              await _model.pageViewController!.animateToPage(
                                                                                i,
                                                                                duration: Duration(milliseconds: 500),
                                                                                curve: Curves.ease,
                                                                              );
                                                                              safeSetState(() {});
                                                                            },
                                                                            effect:
                                                                                smooth_page_indicator.ExpandingDotsEffect(
                                                                              expansionFactor: 3.34,
                                                                              spacing: 4.0,
                                                                              radius: 12.0,
                                                                              dotWidth: slots.length > 1 ? 12.0 : 0.0,
                                                                              dotHeight: slots.length > 1 ? 8.0 : 0.0,
                                                                              dotColor: Color(0xFFE5E5E7),
                                                                              activeDotColor: Color(0xFF79AC2B),
                                                                              paintStyle: PaintingStyle.fill,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: ((_model.dateTime ==
                                                          null) ||
                                                      (_model.court == null))
                                                  ? null
                                                  : () async {
                                                      context.pushNamed(
                                                        CreateGameSecondWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'dateTime':
                                                              serializeParam(
                                                            _model.dateTime,
                                                            ParamType.DateTime,
                                                          ),
                                                          'court':
                                                              serializeParam(
                                                            _model.court,
                                                            ParamType
                                                                .SupabaseRow,
                                                          ),
                                                          'day': serializeParam(
                                                            _model.day,
                                                            ParamType.DateTime,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                              text: 'Далее',
                                              icon: Icon(
                                                Icons.arrow_forward_ios,
                                                size: 15.0,
                                              ),
                                              options: FFButtonOptions(
                                                width: double.infinity,
                                                height: 48.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconAlignment:
                                                    IconAlignment.end,
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmallFamily,
                                                          color: Colors.white,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmallIsCustom,
                                                        ),
                                                elevation: 0.0,
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                disabledColor:
                                                    Color(0xFFF1F2F3),
                                                disabledTextColor:
                                                    Color(0xFF94969E),
                                              ),
                                            ),
                                          ],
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
          ),
        ));
  }
}
