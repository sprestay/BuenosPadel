import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'cancel_game_model.dart';
export 'cancel_game_model.dart';

class CancelGameWidget extends StatefulWidget {
  const CancelGameWidget({
    super.key,
    required this.game,
    required this.gamePlayers,
  });

  final GamesRow? game;
  final List<GamePlayerRow>? gamePlayers;

  @override
  State<CancelGameWidget> createState() => _CancelGameWidgetState();
}

class _CancelGameWidgetState extends State<CancelGameWidget> {
  late CancelGameModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CancelGameModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.user = await UsersTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'user',
          currentUserUid,
        ),
      );
      _model.gamePlayers = widget.gamePlayers!
          .where((e) => e.player != _model.user?.firstOrNull?.id)
          .toList()
          .toList()
          .cast<GamePlayerRow>();
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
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
            width: double.infinity,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(0.0),
                bottomRight: Radius.circular(0.0),
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                    child: Container(
                      width: 44.0,
                      height: 6.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFC9CACF),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 28.0,
                          height: 28.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFF7F7F7),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 16.0,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 28.0,
                          height: 28.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFF7F7F7),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.close,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 20.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: Color(0xFFF1F2F3),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 12.0, 12.0, 12.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 56.0,
                              height: 56.0,
                              decoration: BoxDecoration(
                                color: Color(0x1EEF4444),
                                shape: BoxShape.circle,
                              ),
                              child: Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Icon(
                                  FFIcons.kdangerCircle,
                                  color: Color(0xFFEF4444),
                                  size: 40.0,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 8.0, 0.0, 0.0),
                              child: Text(
                                'Отменить игру?',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Onest',
                                      fontSize: 20.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w800,
                                    ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 4.0, 0.0, 0.0),
                              child: Text(
                                'Внимание! При отмене игры менее чем за 24 часа плата за бронирование корта не возвращается. Все участники получат уведомление.',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .bodyMediumFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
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
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        while (_model.gamePlayers.isNotEmpty) {
                          await GameCanceledTable().insert({
                            'user': _model.gamePlayers.firstOrNull?.player,
                            'game': widget.game?.id,
                            'isReaded': false,
                          });
                          _model.player = await UsersTable().queryRows(
                            queryFn: (q) => q.eqOrNull(
                              'id',
                              _model.gamePlayers.firstOrNull?.player,
                            ),
                          );
                          await SendNotificationCall.call(
                            telegramId: _model.player?.firstOrNull?.telegramId,
                            text: ' Игра${dateTimeFormat(
                              "dd.MM.yyyy",
                              widget.game?.date,
                              locale: FFLocalizations.of(context).languageCode,
                            )} в ${dateTimeFormat(
                              "Hm",
                              widget.game?.time?.time,
                              locale: FFLocalizations.of(context).languageCode,
                            )} была отменена!',
                          );

                          _model.removeAtIndexFromGamePlayers(0);
                          safeSetState(() {});
                        }
                        await GameInvitesTable().delete(
                          matchingRows: (rows) => rows.eqOrNull(
                            'game',
                            widget.game?.id,
                          ),
                        );
                        await GamePlayerTable().delete(
                          matchingRows: (rows) => rows.eqOrNull(
                            'game',
                            widget.game?.id,
                          ),
                        );
                        await GameRequestsTable().delete(
                          matchingRows: (rows) => rows.eqOrNull(
                            'game',
                            widget.game?.id,
                          ),
                        );
                        await GamesTable().update(
                          data: {
                            'isCanceled': true,
                            'isEnded': true,
                          },
                          matchingRows: (rows) => rows.eqOrNull(
                            'id',
                            widget.game?.id,
                          ),
                        );
                        if (functions.isDifference24HoursOrMore(
                            widget.game?.date, widget.game?.time?.time)) {
                          await UsersTable().update(
                            data: {
                              'balance': valueOrDefault<double>(
                                    containerUsersRow?.balance,
                                    0.0,
                                  ) +
                                  valueOrDefault<double>(
                                    widget.game?.price,
                                    0.0,
                                  ),
                            },
                            matchingRows: (rows) => rows.eqOrNull(
                              'user',
                              currentUserUid,
                            ),
                          );
                        }
                        Navigator.pop(context, true);

                        safeSetState(() {});
                      },
                      text: 'Отменить игру',
                      icon: Icon(
                        FFIcons.kcircleTopDown,
                        size: 15.0,
                      ),
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 48.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFFEF4444),
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  fontFamily: 'Onest',
                                  color: Colors.white,
                                  fontSize: 15.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
