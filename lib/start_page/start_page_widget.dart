import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'start_page_model.dart';
export 'start_page_model.dart';

class StartPageWidget extends StatefulWidget {
  const StartPageWidget({super.key});

  static String routeName = 'startPage';
  static String routePath = 'startPage';

  @override
  State<StartPageWidget> createState() => _StartPageWidgetState();
}

class _StartPageWidgetState extends State<StartPageWidget> {
  late StartPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StartPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.user = await UsersTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'user',
          currentUserUid,
        ),
      );
      if (_model.user?.firstOrNull?.club != null) {
        _model.chatsQuary = await ChatsTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'isClub',
            _model.user?.firstOrNull?.club,
          ),
        );
        _model.chats = _model.chatsQuary!.toList().cast<ChatsRow>();
        safeSetState(() {});
        while (_model.chats.isNotEmpty) {
          _model.chatUser = await ChatUserTable().queryRows(
            queryFn: (q) => q
                .eqOrNull(
                  'user',
                  _model.user?.firstOrNull?.id,
                )
                .eqOrNull(
                  'chat',
                  _model.chats.firstOrNull?.id,
                ),
          );
          if (!(_model.chatUser != null && (_model.chatUser)!.isNotEmpty)) {
            _model.chatUserCreated = await ChatUserTable().insert({
              'user': _model.user?.firstOrNull?.id,
              'chat': _model.chats.firstOrNull?.id,
            });
            await MessagesTable().insert({
              'text':
                  '${_model.user?.firstOrNull?.firstName} присоединился к чату',
              'chat': _model.chats.firstOrNull?.id,
            });
          }
          _model.removeAtIndexFromChats(0);
          safeSetState(() {});
        }
      }
      _model.supportChat = await ChatUserTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'user',
              _model.user?.lastOrNull?.id,
            )
            .eqOrNull(
              'isSupport',
              true,
            ),
      );
      if (!(_model.supportChat != null && (_model.supportChat)!.isNotEmpty)) {
        _model.chat = await ChatsTable().insert({
          'last_update': supaSerialize<DateTime>(getCurrentTimestamp),
          'isStarted': false,
          'isSupport': true,
        });
        await ChatUserTable().insert({
          'user': _model.user?.firstOrNull?.id,
          'chat': _model.chat?.id,
          'isNotifications': true,
          'isSupport': true,
        });
      }
      _model.employee = await EmployeesTable().queryRows(
        queryFn: (q) => q.or(
            "username.eq.${_model.user?.firstOrNull?.username}, username.eq.${'@${_model.user?.firstOrNull?.username}'}"),
      );
      if (_model.user?.firstOrNull?.isEmployeeDate != null) {
        await UsersTable().update(
          data: {
            'isEmployeeImage': _model.employee?.firstOrNull?.photoUrl,
          },
          matchingRows: (rows) => rows.eqOrNull(
            'user',
            currentUserUid,
          ),
        );

        context.goNamed(QrCodeScannerWidget.routeName);
      } else {
        if (_model.user?.firstOrNull?.isTrainerDate != null) {
          await UsersTable().update(
            data: {
              'isEmployeeImage': _model.employee?.firstOrNull?.photoUrl,
            },
            matchingRows: (rows) => rows.eqOrNull(
              'user',
              currentUserUid,
            ),
          );

          context.goNamed(IsTrainerHomePageWidget.routeName);
        } else {
          if (_model.employee != null && (_model.employee)!.isNotEmpty) {
            if (_model.employee?.firstOrNull?.isTrainer == true) {
              await UsersTable().update(
                data: {
                  'isTrainer': _model.employee?.firstOrNull?.club,
                  'isEmployeeImage': _model.employee?.firstOrNull?.photoUrl,
                },
                matchingRows: (rows) => rows.eqOrNull(
                  'user',
                  currentUserUid,
                ),
              );
            } else {
              await UsersTable().update(
                data: {
                  'isEmployee': _model.employee?.firstOrNull?.club,
                  'isEmployeeImage': _model.employee?.firstOrNull?.photoUrl,
                },
                matchingRows: (rows) => rows.eqOrNull(
                  'user',
                  currentUserUid,
                ),
              );
            }

            await EmployeesTable().update(
              data: {
                'user': _model.user?.firstOrNull?.id,
              },
              matchingRows: (rows) => rows.eqOrNull(
                'username',
                _model.user?.firstOrNull?.username,
              ),
            );
          }
          if (_model.user?.firstOrNull?.club != null) {
            if (FFAppState().onBoard == true) {
              _model.parameter = await actions.getTelegramStartParam();

              context.goNamed(
                HomePageWidget.routeName,
                queryParameters: {
                  'game': serializeParam(
                    _model.parameter,
                    ParamType.String,
                  ),
                }.withoutNulls,
              );
            } else {
              context.goNamed(OnBoardWidget.routeName);
            }
          } else {
            context.goNamed(ChooseCourtWidget.routeName);
          }
        }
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
    context.watch<FFAppState>();

    return Title(
        title: 'startPage',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          ),
        ));
  }
}
