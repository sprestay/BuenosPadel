import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/deposit_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'create_game_fourth_model.dart';
export 'create_game_fourth_model.dart';

class CreateGameFourthWidget extends StatefulWidget {
  const CreateGameFourthWidget({
    super.key,
    required this.dateTime,
    required this.isPublic,
    required this.lvl,
    required this.lvlDigitals,
    required this.court,
    required this.day,
  });

  final DateTime? dateTime;
  final bool? isPublic;
  final String? lvl;
  final String? lvlDigitals;
  final CourtRow? court;
  final DateTime? day;

  static String routeName = 'createGameFourth';
  static String routePath = 'createGameFourth';

  @override
  State<CreateGameFourthWidget> createState() => _CreateGameFourthWidgetState();
}

class _CreateGameFourthWidgetState extends State<CreateGameFourthWidget> {
  late CreateGameFourthModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateGameFourthModel());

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
        title: 'createGameFourth',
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
              child: Stack(
                children: [
                  StreamBuilder<List<UsersRow>>(
                    stream: _model.containerSupabaseStream ??= SupaFlow.client
                        .from("users")
                        .stream(primaryKey: ['id'])
                        .eqOrNull(
                          'user',
                          currentUserUid,
                        )
                        .map((list) =>
                            list.map((item) => UsersRow(item)).toList()),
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
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 16.0, 16.0, 16.0),
                          child: FutureBuilder<List<PurchasesRow>>(
                            future: PurchasesTable().querySingleRow(
                              queryFn: (q) => q
                                  .eqOrNull(
                                    'club',
                                    widget.court?.club,
                                  )
                                  .eqOrNull(
                                    'user',
                                    containerUsersRow?.id,
                                  )
                                  .gtOrNull(
                                    'isAbonementRentsQuantity',
                                    0,
                                  )
                                  .gtOrNull(
                                    'isAbonementEnd',
                                    supaSerialize<DateTime>(
                                        getCurrentTimestamp),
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
                              List<PurchasesRow> columnPurchasesRowList =
                                  snapshot.data!;

                              final columnPurchasesRow =
                                  columnPurchasesRowList.isNotEmpty
                                      ? columnPurchasesRowList.first
                                      : null;

                              return Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Container(
                                      decoration: BoxDecoration(),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  context.safePop();
                                                },
                                                child: Container(
                                                  width: 40.0,
                                                  height: 40.0,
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
                                                      Icons.arrow_back_ios_new,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: Text(
                                              'Создать игру',
                                              style:
                                                  FlutterFlowTheme.of(context)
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
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF79AC2B),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Text(
                                                    '1',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          color: Colors.white,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 4.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF79AC2B),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF79AC2B),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Text(
                                                    '2',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 4.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF79AC2B),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF79AC2B),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Text(
                                                    '3',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 4.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF79AC2B),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF044184),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Text(
                                                    '4',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Onest',
                                                          color: Colors.white,
                                                          fontSize: 13.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 2.0)),
                                          ),
                                          Flexible(
                                            child: SingleChildScrollView(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 16.0,
                                                                0.0, 4.0),
                                                    child: Text(
                                                      'Оплата корта',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily: 'Onest',
                                                            fontSize: 24.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                          ),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Выберите способ оплаты бронирования',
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
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 16.0,
                                                                0.0, 16.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                        border: Border.all(
                                                          color:
                                                              Color(0xFFF1F2F3),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    12.0,
                                                                    12.0,
                                                                    12.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              _model.checkboxValue ==
                                                                      true
                                                                  ? '${((widget.court!.price!) / 4).toString()} ₽'
                                                                  : '${widget.court?.price?.toString()} ₽',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Onest',
                                                                    fontSize:
                                                                        20.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                            ),
                                                            if (_model
                                                                    .checkboxValue ==
                                                                true)
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            4.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Ваша доля: ${valueOrDefault<String>(
                                                                    ((widget.court!.price!) /
                                                                            4)
                                                                        .toString(),
                                                                    '0',
                                                                  )} ₽ (${widget.court?.price?.toString()} ₽ ÷ 4 игрока)',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        fontSize:
                                                                            13.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                      ),
                                                                ),
                                                              ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Text(
                                                                'Корт №${widget.court?.number?.toString()} • ${functions.formatDateTimeNew(widget.dateTime)}, ${dateTimeFormat(
                                                                  "Hm",
                                                                  widget
                                                                      .dateTime,
                                                                  locale: FFLocalizations.of(
                                                                          context)
                                                                      .languageCode,
                                                                )}',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          FlutterFlowTheme.of(context)
                                                                              .bodyMediumFamily,
                                                                      color: Color(
                                                                          0xFF94969E),
                                                                      fontSize:
                                                                          13.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      useGoogleFonts:
                                                                          !FlutterFlowTheme.of(context)
                                                                              .bodyMediumIsCustom,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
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
                                                      _model.isCard = true;
                                                      _model.isDeposit = false;
                                                      _model.isAbonement =
                                                          false;
                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color: _model.isCard ==
                                                                true
                                                            ? Color(0x1579AC2B)
                                                            : Color(0xFFF7F7F7),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  valueOrDefault<
                                                                      double>(
                                                            _model.isCard ==
                                                                    true
                                                                ? 12.0
                                                                : 0.0,
                                                            0.0,
                                                          )),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  valueOrDefault<
                                                                      double>(
                                                            _model.isCard ==
                                                                    true
                                                                ? 12.0
                                                                : 0.0,
                                                            0.0,
                                                          )),
                                                          topLeft:
                                                              Radius.circular(
                                                                  12.0),
                                                          topRight:
                                                              Radius.circular(
                                                                  12.0),
                                                        ),
                                                        border: Border.all(
                                                          color: _model
                                                                      .isCard ==
                                                                  true
                                                              ? Color(
                                                                  0xFF79AC2B)
                                                              : Color(
                                                                  0x00000000),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    12.0,
                                                                    12.0,
                                                                    12.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Container(
                                                                  width: 34.0,
                                                                  height: 34.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: _model.isCard ==
                                                                            true
                                                                        ? Color(
                                                                            0xFF79AC2B)
                                                                        : FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    shape: BoxShape
                                                                        .rectangle,
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: _model.isCard ==
                                                                              true
                                                                          ? Color(
                                                                              0xFF79AC2B)
                                                                          : FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                      width:
                                                                          2.0,
                                                                    ),
                                                                  ),
                                                                  child: Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kcard,
                                                                      color: _model.isCard ==
                                                                              true
                                                                          ? Colors
                                                                              .white
                                                                          : Color(
                                                                              0xFF94969E),
                                                                      size:
                                                                          18.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        'Visa •••• 4512',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              fontFamily: 'Onest',
                                                                              color: _model.isCard == true ? Color(0xFF6B9625) : FlutterFlowTheme.of(context).primaryText,
                                                                              fontSize: 15.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                            ),
                                                                      ),
                                                                      Text(
                                                                        'Срок действия: 09/26',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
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
                                                            if (_model.eee ==
                                                                true)
                                                              FFButtonWidget(
                                                                onPressed: () {
                                                                  print(
                                                                      'Button pressed ...');
                                                                },
                                                                text:
                                                                    'Добавить',
                                                                options:
                                                                    FFButtonOptions(
                                                                  height: 32.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                  iconAlignment:
                                                                      IconAlignment
                                                                          .end,
                                                                  iconPadding: EdgeInsetsDirectional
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
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                  elevation:
                                                                      0.0,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12.0),
                                                                ),
                                                              ),
                                                            Icon(
                                                              Icons.close,
                                                              color: Color(
                                                                  0xFF94969E),
                                                              size: 20.0,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 2.0,
                                                                0.0, 2.0),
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
                                                        _model.isCard = false;
                                                        _model.isDeposit = true;
                                                        _model.isAbonement =
                                                            false;
                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        width: double.infinity,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: _model
                                                                      .isDeposit ==
                                                                  true
                                                              ? Color(
                                                                  0x1579AC2B)
                                                              : Color(
                                                                  0xFFF7F7F7),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    valueOrDefault<
                                                                        double>(
                                                              _model.isDeposit ==
                                                                      true
                                                                  ? 12.0
                                                                  : 0.0,
                                                              0.0,
                                                            )),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    valueOrDefault<
                                                                        double>(
                                                              _model.isDeposit ==
                                                                      true
                                                                  ? 12.0
                                                                  : 0.0,
                                                              0.0,
                                                            )),
                                                            topLeft:
                                                                Radius.circular(
                                                                    valueOrDefault<
                                                                        double>(
                                                              _model.isDeposit ==
                                                                      true
                                                                  ? 12.0
                                                                  : 0.0,
                                                              0.0,
                                                            )),
                                                            topRight:
                                                                Radius.circular(
                                                                    valueOrDefault<
                                                                        double>(
                                                              _model.isDeposit ==
                                                                      true
                                                                  ? 12.0
                                                                  : 0.0,
                                                              0.0,
                                                            )),
                                                          ),
                                                          border: Border.all(
                                                            color: _model
                                                                        .isDeposit ==
                                                                    true
                                                                ? Color(
                                                                    0xFF79AC2B)
                                                                : Color(
                                                                    0x00000000),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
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
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Container(
                                                                    width: 34.0,
                                                                    height:
                                                                        34.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: _model.isDeposit ==
                                                                              true
                                                                          ? Color(
                                                                              0xFF79AC2B)
                                                                          : FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      shape: BoxShape
                                                                          .rectangle,
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: _model.isDeposit ==
                                                                                true
                                                                            ? Color(0xFF79AC2B)
                                                                            : FlutterFlowTheme.of(context).secondaryBackground,
                                                                        width:
                                                                            2.0,
                                                                      ),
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
                                                                            .kwadOfMoney,
                                                                        color: _model.isDeposit ==
                                                                                true
                                                                            ? Colors.white
                                                                            : Color(0xFF94969E),
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Text(
                                                                          'Депозит',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Onest',
                                                                                color: _model.isDeposit == true ? Color(0xFF6B9625) : FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: 15.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                        ),
                                                                        Text(
                                                                          containerUsersRow?.balance == 0.0
                                                                              ? 'Депозит пустой: 0'
                                                                              : '${containerUsersRow?.balance?.toString()} ₽',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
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
                                                              FFButtonWidget(
                                                                onPressed:
                                                                    () async {
                                                                  await showModalBottomSheet(
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    enableDrag:
                                                                        false,
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (context) {
                                                                      return GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(context)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              MediaQuery.viewInsetsOf(context),
                                                                          child:
                                                                              DepositWidget(
                                                                            user:
                                                                                containerUsersRow!,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).then((value) =>
                                                                      safeSetState(
                                                                          () {}));

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                text:
                                                                    'Пополнить',
                                                                options:
                                                                    FFButtonOptions(
                                                                  height: 32.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                  iconAlignment:
                                                                      IconAlignment
                                                                          .end,
                                                                  iconPadding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  color: Color(
                                                                      0xFF79AC2B),
                                                                  textStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        fontSize:
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                  elevation:
                                                                      0.0,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12.0),
                                                                ),
                                                                showLoadingIndicator:
                                                                    false,
                                                              ),
                                                            ],
                                                          ),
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
                                                      if (columnPurchasesRow
                                                              ?.id !=
                                                          null) {
                                                        _model.isCard = false;
                                                        _model.isDeposit =
                                                            false;
                                                        _model.isAbonement =
                                                            true;
                                                        safeSetState(() {});
                                                        safeSetState(() {
                                                          _model.checkboxValue =
                                                              false;
                                                        });
                                                      }
                                                    },
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            _model.isAbonement ==
                                                                    true
                                                                ? Color(
                                                                    0x1579AC2B)
                                                                : Color(
                                                                    0xFFF7F7F7),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  12.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  12.0),
                                                          topLeft:
                                                              Radius.circular(
                                                                  valueOrDefault<
                                                                      double>(
                                                            _model.isAbonement ==
                                                                    true
                                                                ? 12.0
                                                                : 0.0,
                                                            0.0,
                                                          )),
                                                          topRight:
                                                              Radius.circular(
                                                                  valueOrDefault<
                                                                      double>(
                                                            _model.isAbonement ==
                                                                    true
                                                                ? 12.0
                                                                : 0.0,
                                                            0.0,
                                                          )),
                                                        ),
                                                        border: Border.all(
                                                          color: _model
                                                                      .isAbonement ==
                                                                  true
                                                              ? Color(
                                                                  0xFF79AC2B)
                                                              : Color(
                                                                  0x00000000),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    12.0,
                                                                    12.0,
                                                                    12.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Container(
                                                                  width: 34.0,
                                                                  height: 34.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: _model.isAbonement ==
                                                                            true
                                                                        ? Color(
                                                                            0xFF79AC2B)
                                                                        : FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    shape: BoxShape
                                                                        .rectangle,
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: _model.isAbonement ==
                                                                              true
                                                                          ? Color(
                                                                              0xFF79AC2B)
                                                                          : FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                      width:
                                                                          2.0,
                                                                    ),
                                                                  ),
                                                                  child: Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kaccessibility,
                                                                      color: _model.isAbonement ==
                                                                              true
                                                                          ? Colors
                                                                              .white
                                                                          : Color(
                                                                              0xFF94969E),
                                                                      size:
                                                                          18.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        columnPurchasesRow?.id !=
                                                                                null
                                                                            ? 'Абонемент'
                                                                            : 'Абонемент не куплен',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              fontFamily: 'Onest',
                                                                              color: _model.isAbonement == true ? Color(0xFF6B9625) : FlutterFlowTheme.of(context).primaryText,
                                                                              fontSize: 15.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                            ),
                                                                      ),
                                                                      Text(
                                                                        columnPurchasesRow?.id !=
                                                                                null
                                                                            ? 'Осталось: ${columnPurchasesRow?.isAbonementRentsQuantity?.toString()} игр'
                                                                            : 'Абонемент не куплен',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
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
                                                            if (columnPurchasesRow
                                                                    ?.id ==
                                                                null)
                                                              FFButtonWidget(
                                                                onPressed:
                                                                    () async {
                                                                  context
                                                                      .pushNamed(
                                                                    ShopPageWidget
                                                                        .routeName,
                                                                    queryParameters:
                                                                        {
                                                                      'isAbonement':
                                                                          serializeParam(
                                                                        true,
                                                                        ParamType
                                                                            .bool,
                                                                      ),
                                                                    }.withoutNulls,
                                                                  );
                                                                },
                                                                text: 'Купить',
                                                                options:
                                                                    FFButtonOptions(
                                                                  height: 32.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                  iconAlignment:
                                                                      IconAlignment
                                                                          .end,
                                                                  iconPadding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  color: Color(
                                                                      0xFF79AC2B),
                                                                  textStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        fontSize:
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                  elevation:
                                                                      0.0,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12.0),
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (_model.isAbonement ==
                                                      false)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  16.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: double.infinity,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.0),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFF1F2F3),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      12.0,
                                                                      12.0,
                                                                      12.0,
                                                                      12.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Theme(
                                                                    data:
                                                                        ThemeData(
                                                                      checkboxTheme:
                                                                          CheckboxThemeData(
                                                                        visualDensity:
                                                                            VisualDensity.compact,
                                                                        materialTapTargetSize:
                                                                            MaterialTapTargetSize.shrinkWrap,
                                                                        shape:
                                                                            RoundedRectangleBorder(
                                                                          borderRadius:
                                                                              BorderRadius.circular(4.0),
                                                                        ),
                                                                      ),
                                                                      unselectedWidgetColor:
                                                                          Color(
                                                                              0xFF94969E),
                                                                    ),
                                                                    child:
                                                                        Checkbox(
                                                                      value: _model
                                                                              .checkboxValue ??=
                                                                          false,
                                                                      onChanged:
                                                                          (newValue) async {
                                                                        safeSetState(() =>
                                                                            _model.checkboxValue =
                                                                                newValue!);
                                                                      },
                                                                      side: (Color(0xFF94969E) !=
                                                                              null)
                                                                          ? BorderSide(
                                                                              width: 2,
                                                                              color: Color(0xFF94969E),
                                                                            )
                                                                          : null,
                                                                      activeColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primary,
                                                                      checkColor:
                                                                          Colors
                                                                              .white,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Разделить стоимость между участниками',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Onest',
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
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            8.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Каждый участник заплатит свою долю при присоединении к игре. Вы получите деньги в виде баллов на баланс.',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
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
                                        ],
                                      ),
                                    ),
                                  ),
                                  FFButtonWidget(
                                    onPressed: (((_model.isCard == false) &&
                                                (_model.isDeposit == false) &&
                                                (_model.isAbonement ==
                                                    false)) ||
                                            ((_model.isDeposit == true) &&
                                                (_model.checkboxValue == true
                                                    ? (containerUsersRow!
                                                            .balance! <
                                                        ((widget.court!
                                                                .price!) /
                                                            4))
                                                    : (containerUsersRow!
                                                            .balance! <
                                                        widget
                                                            .court!.price!))))
                                        ? null
                                        : () async {
                                            _model.isPressed = true;
                                            safeSetState(() {});
                                            _model.gameExist =
                                                await GamesTable().queryRows(
                                              queryFn: (q) => q
                                                  .eqOrNull(
                                                    'court',
                                                    widget.court?.id,
                                                  )
                                                  .eqOrNull(
                                                    'date',
                                                    supaSerialize<DateTime>(
                                                        getCurrentTimestamp),
                                                  )
                                                  .eqOrNull(
                                                    'time',
                                                    supaSerialize<PostgresTime>(
                                                        PostgresTime(
                                                            widget.dateTime)),
                                                  )
                                                  .eqOrNull(
                                                    'isEnded',
                                                    false,
                                                  ),
                                            );
                                            if (_model.gameExist != null &&
                                                (_model.gameExist)!
                                                    .isNotEmpty) {
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Игра уже создана!',
                                                    style: TextStyle(
                                                      fontFamily: 'Onest',
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 15.0,
                                                    ),
                                                  ),
                                                  duration: Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                ),
                                              );
                                              _model.isPressed = false;
                                              safeSetState(() {});
                                            } else {
                                              _model.purchases =
                                                  await PurchasesTable()
                                                      .queryRows(
                                                queryFn: (q) => q,
                                              );
                                              _model.code = await actions
                                                  .generateUniqueCode(
                                                _model.purchases?.toList(),
                                              );
                                              _model.game =
                                                  await GamesTable().insert({
                                                'club': widget.court?.club,
                                                'isPublic': widget.isPublic,
                                                'level': widget.lvl,
                                                'date': supaSerialize<DateTime>(
                                                    widget.day),
                                                'time':
                                                    supaSerialize<PostgresTime>(
                                                        PostgresTime(
                                                            widget.dateTime)),
                                                'creator':
                                                    containerUsersRow?.id,
                                                'isEnded': false,
                                                'court': widget.court?.id,
                                                'isTraining': false,
                                                'courtNumber':
                                                    widget.court?.number,
                                                'isSplitPrice':
                                                    _model.checkboxValue,
                                                'levelDigitals':
                                                    widget.lvlDigitals,
                                                'isCanceled': false,
                                                'price': widget.court?.price,
                                                'code': _model.code,
                                              });
                                              await GamePlayerTable().insert({
                                                'game': _model.game?.id,
                                                'player': containerUsersRow?.id,
                                                'isEnded': false,
                                              });
                                              await PurchasesTable().insert({
                                                'user': containerUsersRow?.id,
                                                'code': _model.code,
                                                'isGame': _model.game?.id,
                                                'club': widget.court?.club,
                                                'price': widget.court?.price,
                                                'lastTimeToGet':
                                                    supaSerialize<DateTime>(
                                                        functions.addMinutes(
                                                            widget.dateTime,
                                                            90)),
                                              });
                                              await UsersTable().update(
                                                data: {
                                                  'balance': _model.isDeposit ==
                                                          true
                                                      ? (_model.checkboxValue ==
                                                              true
                                                          ? valueOrDefault<
                                                              double>(
                                                              (containerUsersRow!
                                                                      .balance!) -
                                                                  ((widget
                                                                          .court!
                                                                          .price!) /
                                                                      4),
                                                              0.0,
                                                            )
                                                          : valueOrDefault<
                                                              double>(
                                                              (containerUsersRow!
                                                                      .balance!) -
                                                                  (widget
                                                                      .court!
                                                                      .price!),
                                                              0.0,
                                                            ))
                                                      : containerUsersRow
                                                          ?.balance,
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  containerUsersRow?.id,
                                                ),
                                              );
                                              if (_model.isAbonement == true) {
                                                await PurchasesTable().update(
                                                  data: {
                                                    'isAbonementRentsQuantity':
                                                        (columnPurchasesRow!
                                                                .isAbonementRentsQuantity!) -
                                                            1,
                                                  },
                                                  matchingRows: (rows) =>
                                                      rows.eqOrNull(
                                                    'id',
                                                    columnPurchasesRow.id,
                                                  ),
                                                );
                                              }
                                              _model.chat =
                                                  await ChatsTable().insert({
                                                'isGame': _model.game?.id,
                                                'last_update':
                                                    supaSerialize<DateTime>(
                                                        getCurrentTimestamp),
                                                'isStarted': true,
                                              });
                                              await ChatUserTable().insert({
                                                'user': containerUsersRow?.id,
                                                'chat': _model.chat?.id,
                                                'isNotifications': true,
                                              });
                                              await MessagesTable().insert({
                                                'text':
                                                    'Создана новая игра. Корт №${_model.game?.courtNumber?.toString()}, ${dateTimeFormat(
                                                  "dd.MM.yyyy",
                                                  _model.game?.date,
                                                  locale: FFLocalizations.of(
                                                          context)
                                                      .languageCode,
                                                )}, ${dateTimeFormat(
                                                  "Hm",
                                                  _model.game?.time?.time,
                                                  locale: FFLocalizations.of(
                                                          context)
                                                      .languageCode,
                                                )}',
                                                'chat': _model.chat?.id,
                                              });
                                              await MessagesTable().insert({
                                                'text':
                                                    '${containerUsersRow?.firstName} ${containerUsersRow?.lastName} создал игру и стал  её организатором',
                                                'chat': _model.chat?.id,
                                              });
                                              _model.isPressed = false;
                                              safeSetState(() {});

                                              context.goNamed(
                                                GameCreatedWidget.routeName,
                                                queryParameters: {
                                                  'game': serializeParam(
                                                    _model.game,
                                                    ParamType.SupabaseRow,
                                                  ),
                                                }.withoutNulls,
                                              );
                                            }

                                            safeSetState(() {});
                                          },
                                    text: () {
                                      if (_model.isCard == true) {
                                        return 'Оплатить ${_model.checkboxValue == true ? '${((widget.court!.price!) / 4).toString()} ₽' : '${widget.court?.price?.toString()} ₽'}';
                                      } else if (_model.isDeposit == true) {
                                        return (_model.checkboxValue == true
                                            ? (containerUsersRow!.balance! >=
                                                    ((widget.court!.price!) /
                                                        4)
                                                ? 'Оплатить ${((widget.court!.price!) / 4).toString()} ₽'
                                                : 'Недостаточно средств')
                                            : (containerUsersRow!.balance! >=
                                                    widget.court!.price!
                                                ? 'Оплатить ${'${widget.court?.price?.toString()} ₽'}'
                                                : 'Недостаточно средств'));
                                      } else if (_model.isAbonement == true) {
                                        return 'Потратить абонемент';
                                      } else {
                                        return 'Выберите способ оплаты';
                                      }
                                    }(),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconAlignment: IconAlignment.end,
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmallFamily,
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .titleSmallIsCustom,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(12.0),
                                      disabledColor: Color(0xFFF1F2F3),
                                      disabledTextColor: Color(0xFF94969E),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  if (_model.isPressed == true)
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(),
                    ),
                ],
              ),
            ),
          ),
        ));
  }
}
