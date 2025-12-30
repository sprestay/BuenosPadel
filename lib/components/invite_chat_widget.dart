import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'invite_chat_model.dart';
export 'invite_chat_model.dart';

class InviteChatWidget extends StatefulWidget {
  const InviteChatWidget({
    super.key,
    required this.me,
    required this.userToInvite,
  });

  final UsersRow? me;
  final UsersRow? userToInvite;

  @override
  State<InviteChatWidget> createState() => _InviteChatWidgetState();
}

class _InviteChatWidgetState extends State<InviteChatWidget> {
  late InviteChatModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InviteChatModel());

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
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(12.0),
            topRight: Radius.circular(12.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                  child: Container(
                    width: 43.0,
                    height: 5.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFC9CACF),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Пригласить в игру',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Onest',
                          fontSize: 20.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w800,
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
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                child: Text(
                  'Выберите игру:',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Onest',
                        fontSize: 13.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                child: FutureBuilder<List<GamesRow>>(
                  future: GamesTable().queryRows(
                    queryFn: (q) => q
                        .eqOrNull(
                          'club',
                          widget.me?.club,
                        )
                        .eqOrNull(
                          'isEnded',
                          false,
                        )
                        .eqOrNull(
                          'isCanceled',
                          false,
                        )
                        .eqOrNull(
                          'isStarted',
                          false,
                        )
                        .eqOrNull(
                          'creator',
                          widget.me?.id,
                        )
                        .gteOrNull(
                          'date',
                          supaSerialize<DateTime>(getCurrentTimestamp),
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
                    List<GamesRow> columnGamesRowList = snapshot.data!;

                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: List.generate(columnGamesRowList.length,
                          (columnIndex) {
                        final columnGamesRow = columnGamesRowList[columnIndex];
                        return FutureBuilder<List<GamePlayerRow>>(
                          future: GamePlayerTable().queryRows(
                            queryFn: (q) => q.eqOrNull(
                              'game',
                              columnGamesRow.id,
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
                            List<GamePlayerRow> containerGamePlayerRowList =
                                snapshot.data!;

                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                _model.choisedGame = columnGamesRow;
                                _model.isAlreadyInvited = false;
                                safeSetState(() {});
                              },
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF7F7F7),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 12.0, 12.0, 12.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        width: 20.0,
                                        height: 20.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: columnGamesRow.id ==
                                                    _model.choisedGame?.id
                                                ? Color(0xFF79AC2B)
                                                : Color(0xFF94969E),
                                            width: 2.0,
                                          ),
                                        ),
                                        child: Visibility(
                                          visible: columnGamesRow.id ==
                                              _model.choisedGame?.id,
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 13.0,
                                              height: 13.0,
                                              decoration: BoxDecoration(
                                                color: Color(0xFF79AC2B),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            8.0, 0.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Корт №${columnGamesRow.courtNumber?.toString()} - ${dateTimeFormat(
                                                "dd.MM.yyyy",
                                                columnGamesRow.date,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )}, ${dateTimeFormat(
                                                "Hm",
                                                columnGamesRow.time?.time,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )}',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMediumFamily,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMediumIsCustom,
                                                      ),
                                            ),
                                            Text(
                                              '${containerGamePlayerRowList.length.toString()}/4 игроков • Уровень: ${columnGamesRow.levelDigitals}',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMediumFamily,
                                                    color: Color(0xFF94969E),
                                                    letterSpacing: 0.0,
                                                    useGoogleFonts:
                                                        !FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMediumIsCustom,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    );
                  },
                ),
              ),
              if (_model.isAlreadyInvited == true)
                Text(
                  'Пользователь уже приглашен в данную игру',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).bodyMediumFamily,
                        color: FlutterFlowTheme.of(context).error,
                        fontSize: 15.0,
                        letterSpacing: 0.0,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                      ),
                ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: FFButtonWidget(
                    onPressed: (_model.choisedGame == null)
                        ? null
                        : () async {
                            _model.isAlreadyInvited = false;
                            safeSetState(() {});
                            _model.invite = await GameInvitesTable().queryRows(
                              queryFn: (q) => q
                                  .eqOrNull(
                                    'user',
                                    widget.userToInvite?.id,
                                  )
                                  .eqOrNull(
                                    'game',
                                    _model.choisedGame?.id,
                                  ),
                            );
                            if (_model.invite != null &&
                                (_model.invite)!.isNotEmpty) {
                              _model.isAlreadyInvited = true;
                              safeSetState(() {});
                            } else {
                              await GameInvitesTable().insert({
                                'user': widget.userToInvite?.id,
                                'game': _model.choisedGame?.id,
                                'isReaded': false,
                              });
                              if (widget
                                      .userToInvite?.isInvitesNotifications ==
                                  true) {
                                unawaited(
                                  () async {
                                    await SendInviteNotificationCall.call(
                                      telegramId:
                                          widget.userToInvite?.telegramId,
                                    );
                                  }(),
                                );
                              }
                              Navigator.pop(
                                  context, widget.userToInvite?.firstName);
                            }

                            safeSetState(() {});
                          },
                    text: 'Отправить приглашение',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 52.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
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
                      disabledColor: Color(0xFFF1F2F3),
                      disabledTextColor: Color(0xFF94969E),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
