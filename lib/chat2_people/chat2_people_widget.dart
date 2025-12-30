import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/components/delete_chat_widget.dart';
import '/components/image_full_widget.dart';
import '/components/invite_chat_widget.dart';
import '/components/profile_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:async';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'chat2_people_model.dart';
export 'chat2_people_model.dart';

class Chat2PeopleWidget extends StatefulWidget {
  const Chat2PeopleWidget({
    super.key,
    required this.me,
    required this.partner,
    required this.chat,
  });

  final UsersRow? me;
  final UsersRow? partner;
  final ChatsRow? chat;

  static String routeName = 'chat2People';
  static String routePath = 'chat2People';

  @override
  State<Chat2PeopleWidget> createState() => _Chat2PeopleWidgetState();
}

class _Chat2PeopleWidgetState extends State<Chat2PeopleWidget> {
  late Chat2PeopleModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Chat2PeopleModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await UnreadMessagesTable().delete(
        matchingRows: (rows) => rows
            .eqOrNull(
              'user',
              widget.me?.id,
            )
            .eqOrNull(
              'chat',
              widget.chat?.id,
            ),
      );
    });

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      _model.unreadeMessages1 = await UnreadMessagesTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'user',
              widget.me?.id,
            )
            .eqOrNull(
              'chat',
              widget.chat?.id,
            ),
      );
      FFAppState().readedMessages = functions
          .combineUnreadMessages(FFAppState().readedMessages.toList(),
              _model.unreadeMessages1!.map((e) => e.id).toList().toList())
          .toList()
          .cast<int>();
      FFAppState().selectedChat = 0;
      safeSetState(() {});
      await UnreadMessagesTable().delete(
        matchingRows: (rows) => rows
            .eqOrNull(
              'user',
              widget.me?.id,
            )
            .eqOrNull(
              'chat',
              widget.chat?.id,
            ),
      );
    }();

    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'chat2People',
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
              child: StreamBuilder<List<MessagesRow>>(
                stream: _model.containerSupabaseStream1 ??= SupaFlow.client
                    .from("messages")
                    .stream(primaryKey: ['id'])
                    .eqOrNull(
                      'chat',
                      widget.chat?.id,
                    )
                    .map((list) =>
                        list.map((item) => MessagesRow(item)).toList()),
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
                  List<MessagesRow> containerMessagesRowList = snapshot.data!;

                  return Container(
                    decoration: BoxDecoration(),
                    child: StreamBuilder<List<ChatUserRow>>(
                      stream: _model.containerSupabaseStream2 ??= SupaFlow
                          .client
                          .from("chatUser")
                          .stream(primaryKey: ['id'])
                          .eqOrNull(
                            'chat',
                            widget.chat?.id,
                          )
                          .map((list) =>
                              list.map((item) => ChatUserRow(item)).toList()),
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
                        List<ChatUserRow> containerChatUserRowList =
                            snapshot.data!;

                        return Container(
                          decoration: BoxDecoration(),
                          child: StreamBuilder<List<BlockedUsersRow>>(
                            stream: _model.containerSupabaseStream3 ??= SupaFlow
                                .client
                                .from("blockedUsers")
                                .stream(primaryKey: ['id'])
                                .eqOrNull(
                                  'byWhom',
                                  widget.me?.id,
                                )
                                .map((list) => list
                                    .map((item) => BlockedUsersRow(item))
                                    .toList()),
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
                              List<BlockedUsersRow>
                                  containerBlockedUsersRowList = snapshot.data!;

                              return Container(
                                decoration: BoxDecoration(),
                                child: Stack(
                                  children: [
                                    if (!(containerMessagesRowList.isNotEmpty))
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                FFIcons.kchatRoundDots,
                                                color: Color(0xFF94969E),
                                                size: 40.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 8.0, 0.0, 0.0),
                                                child: Text(
                                                  'Начните разговор!',
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 4.0, 0.0, 0.0),
                                                child: Text(
                                                  'Отправьте первое сообщение, чтобы начать общение в этом чате',
                                                  textAlign: TextAlign.center,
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
                                                        fontSize: 13.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMediumIsCustom,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    Container(
                                      width: double.infinity,
                                      height: 60.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 8.0, 16.0, 8.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  enableDrag: false,
                                                  context: context,
                                                  builder: (context) {
                                                    return GestureDetector(
                                                      onTap: () {
                                                        FocusScope.of(context)
                                                            .unfocus();
                                                        FocusManager.instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                      },
                                                      child: Padding(
                                                        padding: MediaQuery
                                                            .viewInsetsOf(
                                                                context),
                                                        child:
                                                            ProfileCardWidget(
                                                          isRequest: false,
                                                          user:
                                                              widget.partner!,
                                                          isFromChat: true,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) =>
                                                    safeSetState(() {}));
                                              },
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                8.0, 0.0),
                                                    child: wrapWithModel(
                                                      model: _model.avatarModel,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child: AvatarWidget(
                                                        user: widget.partner!,
                                                      ),
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Text(
                                                            '${widget.partner?.firstName} ${widget.partner?.lastName}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'Onest',
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0x1F79AC2B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12.0),
                                                              ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            8.0,
                                                                            4.0,
                                                                            8.0,
                                                                            4.0),
                                                                child: Text(
                                                                  'ур. ${widget.partner?.level}',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: Color(
                                                                            0xFF79AC2B),
                                                                        fontSize:
                                                                            11.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        2.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: 8.0,
                                                              height: 8.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: functions.isTwoMinutesPassed(widget
                                                                            .chat!
                                                                            .lastUpdate!) ==
                                                                        true
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText
                                                                    : Color(
                                                                        0xFF22C55E),
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                            ),
                                                          ),
                                                          Text(
                                                            functions.isTwoMinutesPassed(
                                                                        widget
                                                                            .chat!
                                                                            .lastUpdate!) ==
                                                                    true
                                                                ? 'Не в сети'
                                                                : 'В сети',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: functions.isTwoMinutesPassed(widget
                                                                              .chat!
                                                                              .lastUpdate!) ==
                                                                          true
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText
                                                                      : Color(
                                                                          0xFF22C55E),
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                _model.isMenu = true;
                                                safeSetState(() {});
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
                                                    FFIcons.kmenuDots,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    size: 24.0,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (containerMessagesRowList.isNotEmpty)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 76.0, 16.0, 76.0),
                                        child: Builder(
                                          builder: (context) {
                                            final dates = functions
                                                .getUniqueDates(
                                                    containerMessagesRowList
                                                        .map((e) => e.createdAt)
                                                        .toList())
                                                .sortedList(
                                                    keyOf: (e) => e, desc: true)
                                                .toList();

                                            return ListView.separated(
                                              padding: EdgeInsets.zero,
                                              reverse: true,
                                              scrollDirection: Axis.vertical,
                                              itemCount: dates.length,
                                              separatorBuilder: (_, __) =>
                                                  SizedBox(height: 8.0),
                                              itemBuilder:
                                                  (context, datesIndex) {
                                                final datesItem =
                                                    dates[datesIndex];
                                                return Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      decoration: BoxDecoration(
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
                                                                    16.0,
                                                                    4.0,
                                                                    16.0,
                                                                    4.0),
                                                        child: Text(
                                                          functions
                                                              .formatDateTimeChat(
                                                                  datesItem),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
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
                                                        builder: (context) {
                                                          final messages = containerMessagesRowList
                                                              .where((e) =>
                                                                  functions
                                                                      .extractDateOnly(e
                                                                          .createdAt) ==
                                                                  datesItem)
                                                              .toList()
                                                              .sortedList(
                                                                  keyOf: (e) =>
                                                                      e.createdAt,
                                                                  desc: false)
                                                              .toList();

                                                          return Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: List.generate(
                                                                messages.length,
                                                                (messagesIndex) {
                                                              final messagesItem =
                                                                  messages[
                                                                      messagesIndex];
                                                              return Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Stack(
                                                                    children: [
                                                                      if ((messagesItem.byWhom ==
                                                                              widget
                                                                                  .me?.id) &&
                                                                          (messagesItem.image == null ||
                                                                              messagesItem.image == ''))
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Flexible(
                                                                              flex: 60,
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              flex: 280,
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                decoration: BoxDecoration(
                                                                                  color: Color(0xFF79AC2B),
                                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 12.0, 8.0),
                                                                                  child: Text(
                                                                                    valueOrDefault<String>(
                                                                                      messagesItem.text,
                                                                                      '0',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      if ((messagesItem.byWhom !=
                                                                              widget
                                                                                  .me?.id) &&
                                                                          (messagesItem.image == null ||
                                                                              messagesItem.image == ''))
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Flexible(
                                                                              flex: 280,
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                decoration: BoxDecoration(
                                                                                  color: Color(0xFFF1F2F3),
                                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 12.0, 8.0),
                                                                                  child: Text(
                                                                                    valueOrDefault<String>(
                                                                                      messagesItem.text,
                                                                                      '0',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                          color: Color(0xFF1A1F16),
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              flex: 60,
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      if ((messagesItem.byWhom !=
                                                                              widget
                                                                                  .me?.id) &&
                                                                          (messagesItem.image != null &&
                                                                              messagesItem.image != ''))
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              -1.0,
                                                                              0.0),
                                                                          child:
                                                                              Builder(
                                                                            builder: (context) =>
                                                                                InkWell(
                                                                              splashColor: Colors.transparent,
                                                                              focusColor: Colors.transparent,
                                                                              hoverColor: Colors.transparent,
                                                                              highlightColor: Colors.transparent,
                                                                              onTap: () async {
                                                                                await showDialog(
                                                                                  context: context,
                                                                                  builder: (dialogContext) {
                                                                                    return Dialog(
                                                                                      elevation: 0,
                                                                                      insetPadding: EdgeInsets.zero,
                                                                                      backgroundColor: Colors.transparent,
                                                                                      alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(dialogContext).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: ImageFullWidget(
                                                                                          image: messagesItem.image!,
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                );
                                                                              },
                                                                              child: ClipRRect(
                                                                                borderRadius: BorderRadius.circular(12.0),
                                                                                child: Image.network(
                                                                                  messagesItem.image!,
                                                                                  width: 196.0,
                                                                                  height: 196.0,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      if ((messagesItem.byWhom ==
                                                                              widget
                                                                                  .me?.id) &&
                                                                          (messagesItem.image != null &&
                                                                              messagesItem.image != ''))
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              1.0,
                                                                              0.0),
                                                                          child:
                                                                              Builder(
                                                                            builder: (context) =>
                                                                                InkWell(
                                                                              splashColor: Colors.transparent,
                                                                              focusColor: Colors.transparent,
                                                                              hoverColor: Colors.transparent,
                                                                              highlightColor: Colors.transparent,
                                                                              onTap: () async {
                                                                                await showDialog(
                                                                                  context: context,
                                                                                  builder: (dialogContext) {
                                                                                    return Dialog(
                                                                                      elevation: 0,
                                                                                      insetPadding: EdgeInsets.zero,
                                                                                      backgroundColor: Colors.transparent,
                                                                                      alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(dialogContext).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: ImageFullWidget(
                                                                                          image: messagesItem.image!,
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                );
                                                                              },
                                                                              child: ClipRRect(
                                                                                borderRadius: BorderRadius.circular(12.0),
                                                                                child: Image.network(
                                                                                  messagesItem.image!,
                                                                                  width: 196.0,
                                                                                  height: 196.0,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            valueOrDefault<double>(
                                                                              messagesItem.byWhom == widget.me?.id ? 1.0 : -1.0,
                                                                              0.0,
                                                                            ),
                                                                            0.0),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        dateTimeFormat(
                                                                          "Hm",
                                                                          messagesItem
                                                                              .createdAt,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                              color: Color(0xFF94969E),
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.0,
                                                                              useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        8.0)),
                                                              );
                                                            }).divide(SizedBox(
                                                                height: 8.0)),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 1.0),
                                      child:
                                          StreamBuilder<List<BlockedUsersRow>>(
                                        stream: _model
                                                .containerSupabaseStream4 ??=
                                            SupaFlow.client
                                                .from("blockedUsers")
                                                .stream(primaryKey: ['id'])
                                                .eqOrNull(
                                                  'byWhom',
                                                  widget.partner?.id,
                                                )
                                                .map((list) => list
                                                    .map((item) =>
                                                        BlockedUsersRow(item))
                                                    .toList()),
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
                                          List<BlockedUsersRow>
                                              containerBlockedUsersRowList =
                                              snapshot.data!;

                                          return Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 8.0, 16.0, 8.0),
                                              child: Stack(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                children: [
                                                  if (!(containerBlockedUsersRowList
                                                      .where((e) =>
                                                          e.blocked ==
                                                          widget.me?.id)
                                                      .toList()
                                                      .isNotEmpty))
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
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
                                                            final selectedMedia =
                                                                await selectMedia(
                                                              storageFolderPath:
                                                                  'users/uploads',
                                                              imageQuality: 30,
                                                              mediaSource:
                                                                  MediaSource
                                                                      .photoGallery,
                                                              multiImage: false,
                                                            );
                                                            if (selectedMedia !=
                                                                    null &&
                                                                selectedMedia.every((m) =>
                                                                    validateFileFormat(
                                                                        m.storagePath,
                                                                        context))) {
                                                              safeSetState(() =>
                                                                  _model.isDataUploading_uploadDataWg100000 =
                                                                      true);
                                                              var selectedUploadedFiles =
                                                                  <FFUploadedFile>[];

                                                              var downloadUrls =
                                                                  <String>[];
                                                              try {
                                                                showUploadMessage(
                                                                  context,
                                                                  'Uploading file...',
                                                                  showLoading:
                                                                      true,
                                                                );
                                                                selectedUploadedFiles =
                                                                    selectedMedia
                                                                        .map((m) =>
                                                                            FFUploadedFile(
                                                                              name: m.storagePath.split('/').last,
                                                                              bytes: m.bytes,
                                                                              height: m.dimensions?.height,
                                                                              width: m.dimensions?.width,
                                                                              blurHash: m.blurHash,
                                                                              originalFilename: m.originalFilename,
                                                                            ))
                                                                        .toList();

                                                                downloadUrls =
                                                                    await uploadSupabaseStorageFiles(
                                                                  bucketName:
                                                                      'images',
                                                                  selectedFiles:
                                                                      selectedMedia,
                                                                );
                                                              } finally {
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .hideCurrentSnackBar();
                                                                _model.isDataUploading_uploadDataWg100000 =
                                                                    false;
                                                              }
                                                              if (selectedUploadedFiles
                                                                          .length ==
                                                                      selectedMedia
                                                                          .length &&
                                                                  downloadUrls
                                                                          .length ==
                                                                      selectedMedia
                                                                          .length) {
                                                                safeSetState(
                                                                    () {
                                                                  _model.uploadedLocalFile_uploadDataWg100000 =
                                                                      selectedUploadedFiles
                                                                          .first;
                                                                  _model.uploadedFileUrl_uploadDataWg100000 =
                                                                      downloadUrls
                                                                          .first;
                                                                });
                                                                showUploadMessage(
                                                                    context,
                                                                    'Success!');
                                                              } else {
                                                                safeSetState(
                                                                    () {});
                                                                showUploadMessage(
                                                                    context,
                                                                    'Failed to upload data');
                                                                return;
                                                              }
                                                            }

                                                            _model.image = _model
                                                                .uploadedFileUrl_uploadDataWg100000;
                                                            safeSetState(() {});
                                                          },
                                                          child: Icon(
                                                            FFIcons.kalbum,
                                                            color: Color(
                                                                0xFF94969E),
                                                            size: 24.0,
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            child: Stack(
                                                              children: [
                                                                if (_model.image ==
                                                                        null ||
                                                                    _model.image ==
                                                                        '')
                                                                  Container(
                                                                    width: double
                                                                        .infinity,
                                                                    child:
                                                                        TextFormField(
                                                                      controller:
                                                                          _model
                                                                              .textController,
                                                                      focusNode:
                                                                          _model
                                                                              .textFieldFocusNode,
                                                                      onChanged:
                                                                          (_) =>
                                                                              EasyDebounce.debounce(
                                                                        '_model.textController',
                                                                        Duration(
                                                                            milliseconds:
                                                                                1),
                                                                        () => safeSetState(
                                                                            () {}),
                                                                      ),
                                                                      onFieldSubmitted:
                                                                          (_) async {
                                                                        if (_model.isPressed !=
                                                                            true) {
                                                                          _model.isPressed =
                                                                              true;
                                                                          safeSetState(
                                                                              () {});
                                                                          if (_model.textController.text != '') {
                                                                            _model.message =
                                                                                await MessagesTable().insert({
                                                                              'text': _model.textController.text,
                                                                              'byWhom': widget.me?.id,
                                                                              'chat': widget.chat?.id,
                                                                            });
                                                                            if ((containerChatUserRowList.where((e) => e.user == widget.partner?.id).toList().firstOrNull?.isNotifications == true) &&
                                                                                (widget.partner?.isMessagesNotifications == true)) {
                                                                              unawaited(
                                                                                () async {
                                                                                  await SendMessageNotificationCall.call(
                                                                                    name: widget.me?.firstName,
                                                                                    telegramId: widget.partner?.telegramId,
                                                                                  );
                                                                                }(),
                                                                              );
                                                                            }
                                                                            safeSetState(() {
                                                                              _model.textController?.text = '';
                                                                              _model.textFieldFocusNode?.requestFocus();
                                                                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                                                                _model.textController?.selection = TextSelection.collapsed(
                                                                                  offset: _model.textController!.text.length,
                                                                                );
                                                                              });
                                                                            });
                                                                            await ChatsTable().update(
                                                                              data: {
                                                                                'last_update': supaSerialize<DateTime>(getCurrentTimestamp),
                                                                                'isStarted': true,
                                                                              },
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                widget.chat?.id,
                                                                              ),
                                                                            );
                                                                            await UnreadMessagesTable().insert({
                                                                              'message': _model.message?.id,
                                                                              'user': widget.partner?.id,
                                                                              'chat': widget.chat?.id,
                                                                            });
                                                                            await UsersTable().update(
                                                                              data: {
                                                                                'last_seen': supaSerialize<DateTime>(getCurrentTimestamp),
                                                                              },
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                widget.me?.id,
                                                                              ),
                                                                            );
                                                                          }
                                                                          _model.isPressed =
                                                                              false;
                                                                          safeSetState(
                                                                              () {});
                                                                        }

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      autofocus:
                                                                          false,
                                                                      textInputAction:
                                                                          TextInputAction
                                                                              .done,
                                                                      obscureText:
                                                                          false,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        isDense:
                                                                            true,
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              fontFamily: FlutterFlowTheme.of(context).labelMediumFamily,
                                                                              letterSpacing: 0.0,
                                                                              useGoogleFonts: !FlutterFlowTheme.of(context).labelMediumIsCustom,
                                                                            ),
                                                                        hintText:
                                                                            'Написать сообщение...',
                                                                        hintStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              fontFamily: FlutterFlowTheme.of(context).labelMediumFamily,
                                                                              fontSize: 15.0,
                                                                              letterSpacing: 0.0,
                                                                              useGoogleFonts: !FlutterFlowTheme.of(context).labelMediumIsCustom,
                                                                            ),
                                                                        enabledBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Color(0x00000000),
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(12.0),
                                                                        ),
                                                                        focusedBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Color(0xFF79AC2B),
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(12.0),
                                                                        ),
                                                                        errorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(12.0),
                                                                        ),
                                                                        focusedErrorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(12.0),
                                                                        ),
                                                                        filled:
                                                                            true,
                                                                        fillColor: (_model.textFieldFocusNode?.hasFocus ??
                                                                                false)
                                                                            ? Color(0x1479AC2B)
                                                                            : Color(0xFFF7F7F7),
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                            fontSize:
                                                                                15.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            useGoogleFonts:
                                                                                !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                          ),
                                                                      maxLines:
                                                                          null,
                                                                      cursorColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primaryText,
                                                                      validator: _model
                                                                          .textControllerValidator
                                                                          .asValidator(
                                                                              context),
                                                                    ),
                                                                  ),
                                                                if (_model.image !=
                                                                        null &&
                                                                    _model.image !=
                                                                        '')
                                                                  Container(
                                                                    width: 40.0,
                                                                    height:
                                                                        40.0,
                                                                    child:
                                                                        Stack(
                                                                      children: [
                                                                        ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                          child:
                                                                              Image.network(
                                                                            _model.image!,
                                                                            width:
                                                                                40.0,
                                                                            height:
                                                                                40.0,
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              1.0,
                                                                              -1.0),
                                                                          child:
                                                                              InkWell(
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
                                                                              _model.image = null;
                                                                              safeSetState(() {});
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              width: 16.0,
                                                                              height: 16.0,
                                                                              decoration: BoxDecoration(
                                                                                color: Color(0xADFFFFFF),
                                                                                borderRadius: BorderRadius.circular(2.0),
                                                                              ),
                                                                              child: Align(
                                                                                alignment: AlignmentDirectional(0.0, 0.0),
                                                                                child: Icon(
                                                                                  Icons.close,
                                                                                  color: FlutterFlowTheme.of(context).error,
                                                                                  size: 12.0,
                                                                                ),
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
                                                            var _shouldSetState =
                                                                false;
                                                            if (_model
                                                                    .isPressed !=
                                                                true) {
                                                              if (_model.image !=
                                                                      null &&
                                                                  _model.image !=
                                                                      '') {
                                                                _model.isPressed =
                                                                    true;
                                                                safeSetState(
                                                                    () {});
                                                                _model.message1 =
                                                                    await MessagesTable()
                                                                        .insert({
                                                                  'byWhom':
                                                                      widget.me
                                                                          ?.id,
                                                                  'chat':
                                                                      widget
                                                                          .chat
                                                                          ?.id,
                                                                  'image': _model
                                                                      .image,
                                                                });
                                                                _shouldSetState =
                                                                    true;
                                                                await UnreadMessagesTable()
                                                                    .insert({
                                                                  'message': _model
                                                                      .message1
                                                                      ?.id,
                                                                  'user': widget
                                                                      .partner
                                                                      ?.id,
                                                                  'chat':
                                                                      widget
                                                                          .chat
                                                                          ?.id,
                                                                });
                                                              } else {
                                                                if (_model.textController
                                                                            .text !=
                                                                        '') {
                                                                  _model.isPressed =
                                                                      true;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.message2 =
                                                                      await MessagesTable()
                                                                          .insert({
                                                                    'text': _model
                                                                        .textController
                                                                        .text,
                                                                    'byWhom':
                                                                        widget
                                                                            .me
                                                                            ?.id,
                                                                    'chat':
                                                                        widget
                                                                            .chat
                                                                            ?.id,
                                                                  });
                                                                  _shouldSetState =
                                                                      true;
                                                                  await UnreadMessagesTable()
                                                                      .insert({
                                                                    'message': _model
                                                                        .message2
                                                                        ?.id,
                                                                    'user': widget
                                                                        .partner
                                                                        ?.id,
                                                                    'chat':
                                                                        widget
                                                                            .chat
                                                                            ?.id,
                                                                  });
                                                                } else {
                                                                  if (_shouldSetState)
                                                                    safeSetState(
                                                                        () {});
                                                                  return;
                                                                }
                                                              }

                                                              await ChatsTable()
                                                                  .update(
                                                                data: {
                                                                  'last_update':
                                                                      supaSerialize<
                                                                              DateTime>(
                                                                          getCurrentTimestamp),
                                                                  'isStarted':
                                                                      true,
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  widget
                                                                      .chat?.id,
                                                                ),
                                                              );
                                                              if ((containerChatUserRowList
                                                                          .where((e) =>
                                                                              e.user ==
                                                                              widget
                                                                                  .partner?.id)
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.isNotifications ==
                                                                      true) &&
                                                                  (widget.partner
                                                                          ?.isMessagesNotifications ==
                                                                      true)) {
                                                                unawaited(
                                                                  () async {
                                                                    await SendMessageNotificationCall
                                                                        .call(
                                                                      name: widget
                                                                          .me
                                                                          ?.firstName,
                                                                      telegramId: widget
                                                                          .partner
                                                                          ?.telegramId,
                                                                    );
                                                                  }(),
                                                                );
                                                              }
                                                              safeSetState(() {
                                                                _model
                                                                    .textController
                                                                    ?.clear();
                                                              });
                                                              _model.image =
                                                                  null;
                                                              _model.isPressed =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              await UsersTable()
                                                                  .update(
                                                                data: {
                                                                  'last_seen':
                                                                      supaSerialize<
                                                                              DateTime>(
                                                                          getCurrentTimestamp),
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  widget
                                                                      .me?.id,
                                                                ),
                                                              );
                                                            }
                                                            if (_shouldSetState)
                                                              safeSetState(
                                                                  () {});
                                                          },
                                                          child: Icon(
                                                            FFIcons.kplain,
                                                            color: (_model.textController.text !=
                                                                            '') ||
                                                                    (_model.image !=
                                                                            null &&
                                                                        _model.image !=
                                                                            '')
                                                                ? Color(
                                                                    0xFF79AC2B)
                                                                : Color(
                                                                    0xFF94969E),
                                                            size: 24.0,
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 12.0)),
                                                    ),
                                                  if (containerBlockedUsersRowList
                                                      .where((e) =>
                                                          e.blocked ==
                                                          widget.me?.id)
                                                      .toList()
                                                      .isNotEmpty)
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Icon(
                                                          Icons.lock,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          size: 24.0,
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
                                                            'Этот пользователь ограничил вам возможность отправлять сообщения.',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    if (_model.isMenu == true)
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.isMenu = false;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                            color: Color(0x1A1A1F16),
                                          ),
                                        ),
                                      ),
                                    if (_model.isMenu == true)
                                      Align(
                                        alignment:
                                            AlignmentDirectional(1.0, -1.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 60.0, 8.0, 0.0),
                                          child: Container(
                                            width: 260.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 12.0, 0.0, 12.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(12.0, 0.0,
                                                                12.0, 0.0),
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
                                                        await showModalBottomSheet(
                                                          isScrollControlled:
                                                              true,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          enableDrag: false,
                                                          context: context,
                                                          builder: (context) {
                                                            return GestureDetector(
                                                              onTap: () {
                                                                FocusScope.of(
                                                                        context)
                                                                    .unfocus();
                                                                FocusManager
                                                                    .instance
                                                                    .primaryFocus
                                                                    ?.unfocus();
                                                              },
                                                              child: Padding(
                                                                padding: MediaQuery
                                                                    .viewInsetsOf(
                                                                        context),
                                                                child:
                                                                    InviteChatWidget(
                                                                  me: widget
                                                                      .me!,
                                                                  userToInvite:
                                                                      widget
                                                                          .partner!,
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ).then((value) =>
                                                            safeSetState(
                                                                () {}));
                                                      },
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Icon(
                                                            FFIcons.kshare,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 16.0,
                                                          ),
                                                          Text(
                                                            'Пригласить в игру',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  fontSize:
                                                                      17.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 8.0)),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 12.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 1.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF1F2F3),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(12.0, 0.0,
                                                                12.0, 0.0),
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
                                                        if (containerChatUserRowList
                                                                .where((e) =>
                                                                    e.user ==
                                                                    widget
                                                                        .me?.id)
                                                                .toList()
                                                                .firstOrNull
                                                                ?.isNotifications ==
                                                            true) {
                                                          await ChatUserTable()
                                                              .update(
                                                            data: {
                                                              'isNotifications':
                                                                  false,
                                                            },
                                                            matchingRows:
                                                                (rows) => rows
                                                                    .eqOrNull(
                                                              'id',
                                                              containerChatUserRowList
                                                                  .where((e) =>
                                                                      e.user ==
                                                                      widget.me
                                                                          ?.id)
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.id,
                                                            ),
                                                          );
                                                        } else {
                                                          await ChatUserTable()
                                                              .update(
                                                            data: {
                                                              'isNotifications':
                                                                  true,
                                                            },
                                                            matchingRows:
                                                                (rows) => rows
                                                                    .eqOrNull(
                                                              'id',
                                                              containerChatUserRowList
                                                                  .where((e) =>
                                                                      e.user ==
                                                                      widget.me
                                                                          ?.id)
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.id,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Icon(
                                                            FFIcons.kbellOff,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 16.0,
                                                          ),
                                                          Text(
                                                            containerChatUserRowList
                                                                        .where((e) =>
                                                                            e.user ==
                                                                            widget.me?.id)
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.isNotifications ==
                                                                    true
                                                                ? 'Отключить уведомление'
                                                                : 'Включить уведомление',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  fontSize:
                                                                      17.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 8.0)),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 12.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 1.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF1F2F3),
                                                      ),
                                                    ),
                                                  ),
                                                  Builder(
                                                    builder: (context) =>
                                                        Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  0.0,
                                                                  12.0,
                                                                  0.0),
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
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (dialogContext) {
                                                              return Dialog(
                                                                elevation: 0,
                                                                insetPadding:
                                                                    EdgeInsets
                                                                        .zero,
                                                                backgroundColor:
                                                                    Colors
                                                                        .transparent,
                                                                alignment: AlignmentDirectional(
                                                                        0.0,
                                                                        0.0)
                                                                    .resolve(
                                                                        Directionality.of(
                                                                            context)),
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    FocusScope.of(
                                                                            dialogContext)
                                                                        .unfocus();
                                                                    FocusManager
                                                                        .instance
                                                                        .primaryFocus
                                                                        ?.unfocus();
                                                                  },
                                                                  child:
                                                                      DeleteChatWidget(
                                                                    chat: widget
                                                                        .chat!,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Icon(
                                                              FFIcons
                                                                  .ktrashBinTrash,
                                                              color: Color(
                                                                  0xFFEF4444),
                                                              size: 16.0,
                                                            ),
                                                            Text(
                                                              'Удалить чат',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    fontSize:
                                                                        17.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 12.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 1.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFF1F2F3),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(12.0, 0.0,
                                                                12.0, 0.0),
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
                                                        if (containerBlockedUsersRowList
                                                            .where((e) =>
                                                                e.blocked ==
                                                                widget.partner
                                                                    ?.id)
                                                            .toList()
                                                            .isNotEmpty) {
                                                          await BlockedUsersTable()
                                                              .delete(
                                                            matchingRows:
                                                                (rows) => rows
                                                                    .eqOrNull(
                                                                      'byWhom',
                                                                      widget.me
                                                                          ?.id,
                                                                    )
                                                                    .eqOrNull(
                                                                      'blocked',
                                                                      widget
                                                                          .partner
                                                                          ?.id,
                                                                    ),
                                                          );
                                                        } else {
                                                          await BlockedUsersTable()
                                                              .insert({
                                                            'byWhom':
                                                                widget.me?.id,
                                                            'blocked': widget
                                                                .partner?.id,
                                                          });
                                                        }
                                                      },
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Stack(
                                                            children: [
                                                              if (!(containerBlockedUsersRowList
                                                                  .where((e) =>
                                                                      e.blocked ==
                                                                      widget
                                                                          .partner
                                                                          ?.id)
                                                                  .toList()
                                                                  .isNotEmpty))
                                                                Icon(
                                                                  FFIcons
                                                                      .kforbiddenCircle,
                                                                  color: Color(
                                                                      0xFFEF4444),
                                                                  size: 16.0,
                                                                ),
                                                              if (containerBlockedUsersRowList
                                                                  .where((e) =>
                                                                      e.blocked ==
                                                                      widget
                                                                          .partner
                                                                          ?.id)
                                                                  .toList()
                                                                  .isNotEmpty)
                                                                Icon(
                                                                  FFIcons
                                                                      .kcircleTopDown,
                                                                  color: Color(
                                                                      0xFF22C55E),
                                                                  size: 16.0,
                                                                ),
                                                            ],
                                                          ),
                                                          Text(
                                                            containerBlockedUsersRowList
                                                                    .where((e) =>
                                                                        e.blocked ==
                                                                        widget
                                                                            .partner
                                                                            ?.id)
                                                                    .toList()
                                                                    .isNotEmpty
                                                                ? 'Разблокировать'
                                                                : 'Заблокировать',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  fontSize:
                                                                      17.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 8.0)),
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
