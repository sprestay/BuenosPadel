import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';
import 'notification_settings_model.dart';
export 'notification_settings_model.dart';

class NotificationSettingsWidget extends StatefulWidget {
  const NotificationSettingsWidget({
    super.key,
    required this.user,
  });

  final UsersRow? user;

  static String routeName = 'NotificationSettings';
  static String routePath = 'notificationSettings';

  @override
  State<NotificationSettingsWidget> createState() =>
      _NotificationSettingsWidgetState();
}

class _NotificationSettingsWidgetState
    extends State<NotificationSettingsWidget> {
  late NotificationSettingsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationSettingsModel());

    _model.isAllValue = (widget.user?.isGameRemindNotifications == true) &&
        (widget.user?.isGameUpdatesNotifications == true) &&
        (widget.user?.isInvitesNotifications == true) &&
        (widget.user?.isScoreConfirmationNotifications == true) &&
        (widget.user?.isMessagesNotifications == true) &&
        (widget.user?.isClubNewsNotifications == true) &&
        (widget.user?.isPaymentsNotifications == true) &&
        (widget.user?.isBonusesAndDiscountsNotifications == true);
    _model.isGamesValue = widget.user!.isGameRemindNotifications;
    _model.isGameUpdatesValue = widget.user!.isGameUpdatesNotifications;
    _model.isInvitesValue = widget.user!.isInvitesNotifications;
    _model.isScoreValue = widget.user!.isScoreConfirmationNotifications;
    _model.isMessagesValue = widget.user!.isMessagesNotifications;
    _model.isNewsValue = widget.user!.isClubNewsNotifications;
    _model.isPaymentsValue = widget.user!.isPaymentsNotifications;
    _model.isBDiscountsValue = widget.user!.isBonusesAndDiscountsNotifications;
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
        title: 'NotificationSettings',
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
              child: Stack(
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
                      _model.isSaved = false;
                      safeSetState(() {});
                      _model.timerController.onResetTimer();
                    },
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).headlineSmallFamily,
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          letterSpacing: 0.0,
                          useGoogleFonts: !FlutterFlowTheme.of(context)
                              .headlineSmallIsCustom,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Уведомления',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Onest',
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Все уведомления',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Включить или отключить все уведомления',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isAllValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.isAllValue = newValue);
                                          if (newValue) {
                                            safeSetState(() {
                                              _model.isGamesValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isGameUpdatesValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isInvitesValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isScoreValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isMessagesValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isNewsValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isPaymentsValue = true;
                                            });
                                            safeSetState(() {
                                              _model.isBDiscountsValue = true;
                                            });
                                            await UsersTable().update(
                                              data: {
                                                'isGameRemindNotifications':
                                                    true,
                                                'isBonusesAndDiscountsNotifications':
                                                    true,
                                                'isInvitesNotifications': true,
                                                'isMessagesNotifications': true,
                                                'isPaymentsNotifications': true,
                                                'isClubNewsNotifications': true,
                                                'isGameUpdatesNotifications':
                                                    true,
                                                'isScoreConfirmationNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            safeSetState(() {
                                              _model.isGamesValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isGameUpdatesValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isInvitesValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isScoreValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isMessagesValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isNewsValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isPaymentsValue = false;
                                            });
                                            safeSetState(() {
                                              _model.isBDiscountsValue = false;
                                            });
                                            await UsersTable().update(
                                              data: {
                                                'isGameRemindNotifications':
                                                    false,
                                                'isBonusesAndDiscountsNotifications':
                                                    false,
                                                'isInvitesNotifications': false,
                                                'isMessagesNotifications':
                                                    false,
                                                'isPaymentsNotifications':
                                                    false,
                                                'isClubNewsNotifications':
                                                    false,
                                                'isGameUpdatesNotifications':
                                                    false,
                                                'isScoreConfirmationNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: Text(
                              'Игры и бронирования',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Onest',
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Напоминания об играх',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Уведомления о предстоящих играх',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isGamesValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.isGamesValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isGameRemindNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isGameRemindNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 4.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(0.0),
                                  topRight: Radius.circular(0.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Обновления игр',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Изменения в играх, к которым вы присоединились',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isGameUpdatesValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .isGameUpdatesValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isGameUpdatesNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isGameUpdatesNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 4.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(0.0),
                                  topRight: Radius.circular(0.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Приглашения',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Приглашения присоединиться к играм',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isInvitesValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .isInvitesValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isInvitesNotifications': true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isInvitesNotifications': false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 4.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12.0),
                                  bottomRight: Radius.circular(12.0),
                                  topLeft: Radius.circular(0.0),
                                  topRight: Radius.circular(0.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Подтверждение счета',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Запросы на подтверждение результатов игры',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isScoreValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.isScoreValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isScoreConfirmationNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isScoreConfirmationNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: Text(
                              'Социальное взаимодействие',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Onest',
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(12.0),
                                  topRight: Radius.circular(12.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Сообщения',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Уведомления о новых сообщениях',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isMessagesValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .isMessagesValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isMessagesNotifications': true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isMessagesNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12.0),
                                  bottomRight: Radius.circular(12.0),
                                  topLeft: Radius.circular(0.0),
                                  topRight: Radius.circular(0.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Новости клуба',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Уведомления о событиях и новостях в вашем клубе',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isNewsValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.isNewsValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isClubNewsNotifications': true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isClubNewsNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: Text(
                              'Финансы и платежи',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Onest',
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(12.0),
                                  topRight: Radius.circular(12.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Платежи',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Уведомления о платежах и транзакциях',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isPaymentsValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .isPaymentsValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isPaymentsNotifications': true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isPaymentsNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(12.0),
                                  topRight: Radius.circular(12.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 12.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Бонусы и скидки',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'Уведомления о начислении бонусов и скидках',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Color(0xFF94969E),
                                                  fontSize: 13.0,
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
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Switch(
                                        value: _model.isBDiscountsValue!,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .isBDiscountsValue = newValue);
                                          if (newValue) {
                                            await UsersTable().update(
                                              data: {
                                                'isBonusesAndDiscountsNotifications':
                                                    true,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          } else {
                                            await UsersTable().update(
                                              data: {
                                                'isBonusesAndDiscountsNotifications':
                                                    false,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                widget.user?.id,
                                              ),
                                            );
                                            safeSetState(() {
                                              _model.isAllValue = false;
                                            });
                                            _model.isSaved = true;
                                            safeSetState(() {});
                                            _model.timerController
                                                .onStartTimer();
                                          }
                                        },
                                        activeColor: Colors.white,
                                        activeTrackColor: Color(0xFF79AC2B),
                                        inactiveTrackColor: Color(0xFFF7F7F7),
                                        inactiveThumbColor: Color(0xFF94969E),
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
                  if (_model.isSaved == true)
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
                                12.0, 12.0, 12.0, 12.0),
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
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 0.0, 0.0, 0.0),
                                          child: Text(
                                            'Изменения сохранены',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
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
                                      _model.isSaved = false;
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
              ),
            ),
          ),
        ));
  }
}
