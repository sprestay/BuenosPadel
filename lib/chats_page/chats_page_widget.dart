import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chats_page_model.dart';
export 'chats_page_model.dart';

class ChatsPageWidget extends StatefulWidget {
  const ChatsPageWidget({super.key});

  static String routeName = 'chatsPage';
  static String routePath = 'chatsPage';

  @override
  State<ChatsPageWidget> createState() => _ChatsPageWidgetState();
}

class _ChatsPageWidgetState extends State<ChatsPageWidget> {
  late ChatsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatsPageModel());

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
        title: 'chatsPage',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFFF7F7F7),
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
                  List<UsersRow> meUsersRowList = snapshot.data!;

                  final meUsersRow =
                      meUsersRowList.isNotEmpty ? meUsersRowList.first : null;

                  return Container(
                    decoration: BoxDecoration(),
                    child: StreamBuilder<List<UnreadMessagesRow>>(
                      stream: _model.containerSupabaseStream1 ??= SupaFlow
                          .client
                          .from("unreadMessages")
                          .stream(primaryKey: ['id'])
                          .eqOrNull(
                            'user',
                            meUsersRow?.id,
                          )
                          .map((list) => list
                              .map((item) => UnreadMessagesRow(item))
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
                        List<UnreadMessagesRow> containerUnreadMessagesRowList =
                            snapshot.data!;

                        return Container(
                          decoration: BoxDecoration(),
                          child: StreamBuilder<List<ChatUserRow>>(
                            stream: _model.containerSupabaseStream2 ??= SupaFlow
                                .client
                                .from("chatUser")
                                .stream(primaryKey: ['id'])
                                .eqOrNull(
                                  'user',
                                  meUsersRow?.id,
                                )
                                .map((list) => list
                                    .map((item) => ChatUserRow(item))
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
                              List<ChatUserRow> containerChatUserRowList =
                                  snapshot.data!;

                              return Container(
                                decoration: BoxDecoration(),
                                child: FutureBuilder<List<ChatsRow>>(
                                  future: ChatsTable().queryRows(
                                    queryFn: (q) => q
                                        .inFilterOrNull(
                                          'id',
                                          containerChatUserRowList
                                              .map((e) => e.chat)
                                              .withoutNulls
                                              .toList(),
                                        )
                                        .order('last_update'),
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
                                    List<ChatsRow> containerChatsRowList =
                                        snapshot.data!;

                                    return Container(
                                      decoration: BoxDecoration(),
                                      child: Stack(
                                        children: [
                                          if (!(containerChatsRowList
                                              .where((e) =>
                                                  (e.isClub == null) &&
                                                  (e.isStarted == true))
                                              .toList()
                                              .isNotEmpty))
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Container(
                                                width: double.infinity,
                                                height: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Icon(
                                                          FFIcons.kdialog,
                                                          color:
                                                              Color(0xFF94969E),
                                                          size: 40.0,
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
                                                        child: Text(
                                                          'Здесь пока тихо...',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'Onest',
                                                                fontSize: 17.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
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
                                                          'Личные чаты появятся после начала общения с игроками или тренерами',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                color: Color(
                                                                    0xFF94969E),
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
                                                ),
                                              ),
                                            ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 16.0, 16.0, 70.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(4.0, 4.0,
                                                                4.0, 4.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Flexible(
                                                          child: FFButtonWidget(
                                                            onPressed: () {
                                                              print(
                                                                  'Button pressed ...');
                                                            },
                                                            text: 'Личные',
                                                            icon: Icon(
                                                              FFIcons
                                                                  .kuserRounded,
                                                              size: 12.0,
                                                            ),
                                                            options:
                                                                FFButtonOptions(
                                                              width: double
                                                                  .infinity,
                                                              height: 32.0,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          0.0,
                                                                          0.0),
                                                              iconColor:
                                                                  Colors.white,
                                                              color: Color(
                                                                  0xFF79AC2B),
                                                              textStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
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
                                                                            FontWeight.bold,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              context.pushNamed(
                                                                  ClubChatsPageWidget
                                                                      .routeName);
                                                            },
                                                            text: 'Чат клуба',
                                                            icon: Icon(
                                                              FFIcons
                                                                  .kusersGroupTwoRounded,
                                                              size: 12.0,
                                                            ),
                                                            options:
                                                                FFButtonOptions(
                                                              width: double
                                                                  .infinity,
                                                              height: 32.0,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              iconColor: Color(
                                                                  0xFF94969E),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                              textStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        fontSize:
                                                                            13.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                if (containerChatsRowList
                                                    .where((e) =>
                                                        (e.isClub == null) &&
                                                        (e.isStarted == true))
                                                    .toList()
                                                    .isNotEmpty)
                                                  Flexible(
                                                    child: Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    16.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Builder(
                                                          builder: (context) {
                                                            final chats = containerChatsRowList
                                                                .where((e) =>
                                                                    (e.isClub ==
                                                                        null) &&
                                                                    (e.isStarted ==
                                                                        true))
                                                                .toList()
                                                                .sortedList(
                                                                    keyOf: (e) =>
                                                                        e.lastUpdate!,
                                                                    desc: true)
                                                                .toList();

                                                            return ListView
                                                                .separated(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              itemCount:
                                                                  chats.length,
                                                              separatorBuilder: (_,
                                                                      __) =>
                                                                  SizedBox(
                                                                      height:
                                                                          4.0),
                                                              itemBuilder:
                                                                  (context,
                                                                      chatsIndex) {
                                                                final chatsItem =
                                                                    chats[
                                                                        chatsIndex];
                                                                return FutureBuilder<
                                                                    List<
                                                                        ChatUserRow>>(
                                                                  future: ChatUserTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) => q
                                                                        .eqOrNull(
                                                                          'chat',
                                                                          chatsItem
                                                                              .id,
                                                                        )
                                                                        .neqOrNull(
                                                                          'user',
                                                                          meUsersRow
                                                                              ?.id,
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
                                                                    List<ChatUserRow>
                                                                        stackChatUserRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    final stackChatUserRow = stackChatUserRowList
                                                                            .isNotEmpty
                                                                        ? stackChatUserRowList
                                                                            .first
                                                                        : null;

                                                                    return Stack(
                                                                      children: [
                                                                        if ((chatsItem.isClub ==
                                                                                null) &&
                                                                            (chatsItem.isGame ==
                                                                                null))
                                                                          FutureBuilder<
                                                                              List<UsersRow>>(
                                                                            future:
                                                                                UsersTable().querySingleRow(
                                                                              queryFn: (q) => q.eqOrNull(
                                                                                'id',
                                                                                stackChatUserRow?.user,
                                                                              ),
                                                                            ),
                                                                            builder:
                                                                                (context, snapshot) {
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

                                                                              final containerUsersRow = containerUsersRowList.isNotEmpty ? containerUsersRowList.first : null;

                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  FFAppState().selectedChat = chatsItem.id;
                                                                                  FFAppState().readedMessages = functions.combineUnreadMessages(FFAppState().readedMessages.toList(), containerUnreadMessagesRowList.where((e) => e.chat == chatsItem.id).toList().map((e) => e.id).toList()).toList().cast<int>();
                                                                                  safeSetState(() {});

                                                                                  context.pushNamed(
                                                                                    Chat2PeopleWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'me': serializeParam(
                                                                                        meUsersRow,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                      'partner': serializeParam(
                                                                                        containerUsersRow,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                      'chat': serializeParam(
                                                                                        chatsItem,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                },
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                    borderRadius: BorderRadius.only(
                                                                                      bottomLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      bottomRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                    ),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        AvatarWidget(
                                                                                          key: Key('Keykvs_${chatsIndex}_of_${chats.length}'),
                                                                                          user: containerUsersRow!,
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Padding(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                                                                                            child: Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                Row(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                  children: [
                                                                                                    Text(
                                                                                                      '${containerUsersRow.firstName} ${containerUsersRow.lastName}',
                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                            fontFamily: 'Onest',
                                                                                                            fontSize: 13.0,
                                                                                                            letterSpacing: 0.0,
                                                                                                            fontWeight: FontWeight.bold,
                                                                                                          ),
                                                                                                    ),
                                                                                                    Text(
                                                                                                      functions.formatDateTimeChatHours(chatsItem.lastUpdate!),
                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                            color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                            fontSize: 12.0,
                                                                                                            letterSpacing: 0.0,
                                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ],
                                                                                                ),
                                                                                                Container(
                                                                                                  decoration: BoxDecoration(),
                                                                                                  child: Padding(
                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                                                    child: FutureBuilder<List<MessagesRow>>(
                                                                                                      future: MessagesTable().querySingleRow(
                                                                                                        queryFn: (q) => q
                                                                                                            .eqOrNull(
                                                                                                              'chat',
                                                                                                              chatsItem.id,
                                                                                                            )
                                                                                                            .order('created_at'),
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
                                                                                                        List<MessagesRow> rowMessagesRowList = snapshot.data!;

                                                                                                        final rowMessagesRow = rowMessagesRowList.isNotEmpty ? rowMessagesRowList.first : null;

                                                                                                        return Row(
                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                          children: [
                                                                                                            Flexible(
                                                                                                              child: Text(
                                                                                                                valueOrDefault<String>(
                                                                                                                  rowMessagesRow?.image != null && rowMessagesRow?.image != '' ? 'Фотография' : rowMessagesRow?.text,
                                                                                                                  '0',
                                                                                                                ),
                                                                                                                maxLines: 1,
                                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                      fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                                      color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                      fontSize: 13.0,
                                                                                                                      letterSpacing: 0.0,
                                                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                                    ),
                                                                                                              ),
                                                                                                            ),
                                                                                                            if (containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().isNotEmpty)
                                                                                                              Container(
                                                                                                                decoration: BoxDecoration(
                                                                                                                  color: Color(0xFF79AC2B),
                                                                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                                                                ),
                                                                                                                child: Align(
                                                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                  child: Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 2.0),
                                                                                                                    child: Text(
                                                                                                                      containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length < 100 ? containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length.toString() : '99',
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            fontFamily: 'Onest',
                                                                                                                            color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                                            fontSize: 11.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.bold,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                          ],
                                                                                                        );
                                                                                                      },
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
                                                                              );
                                                                            },
                                                                          ),
                                                                        if (chatsItem.isGame !=
                                                                            null)
                                                                          FutureBuilder<
                                                                              List<GamesRow>>(
                                                                            future:
                                                                                GamesTable().querySingleRow(
                                                                              queryFn: (q) => q.eqOrNull(
                                                                                'id',
                                                                                chatsItem.isGame,
                                                                              ),
                                                                            ),
                                                                            builder:
                                                                                (context, snapshot) {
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
                                                                              List<GamesRow> containerGamesRowList = snapshot.data!;

                                                                              final containerGamesRow = containerGamesRowList.isNotEmpty ? containerGamesRowList.first : null;

                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  FFAppState().selectedChat = chatsItem.id;
                                                                                  FFAppState().readedMessages = functions.combineUnreadMessages(FFAppState().readedMessages.toList(), containerUnreadMessagesRowList.where((e) => e.chat == chatsItem.id).toList().map((e) => e.id).toList()).toList().cast<int>();
                                                                                  safeSetState(() {});
                                                                                  _model.readedMessages = functions.combineUnreadMessages(_model.readedMessages.toList(), containerUnreadMessagesRowList.where((e) => e.chat == chatsItem.id).toList().map((e) => e.id).toList()).toList().cast<int>();
                                                                                  safeSetState(() {});

                                                                                  context.pushNamed(
                                                                                    ChatGameWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'me': serializeParam(
                                                                                        meUsersRow,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                      'chat': serializeParam(
                                                                                        chatsItem,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                      'game': serializeParam(
                                                                                        containerGamesRow,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                },
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: Colors.white,
                                                                                    borderRadius: BorderRadius.only(
                                                                                      bottomLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      bottomRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                    ),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                                                                                          child: Container(
                                                                                            width: 40.0,
                                                                                            height: 40.0,
                                                                                            decoration: BoxDecoration(
                                                                                              color: Color(0xFF3B82F6),
                                                                                              shape: BoxShape.circle,
                                                                                            ),
                                                                                            child: Align(
                                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                                              child: Icon(
                                                                                                FFIcons.ktennisRacket,
                                                                                                color: Colors.white,
                                                                                                size: 24.0,
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Padding(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                                                                                            child: Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                Row(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                  children: [
                                                                                                    Text(
                                                                                                      ' Корт №${containerGamesRow?.courtNumber?.toString()} - ${dateTimeFormat(
                                                                                                        "dd.MM.yyyy",
                                                                                                        containerGamesRow?.date,
                                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                                      )}, ${dateTimeFormat(
                                                                                                        "Hm",
                                                                                                        containerGamesRow?.time?.time,
                                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                                      )}',
                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                            fontFamily: 'Onest',
                                                                                                            fontSize: 13.0,
                                                                                                            letterSpacing: 0.0,
                                                                                                            fontWeight: FontWeight.bold,
                                                                                                          ),
                                                                                                    ),
                                                                                                    Text(
                                                                                                      functions.formatDateTimeChatHours(chatsItem.lastUpdate!),
                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                            color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                            fontSize: 12.0,
                                                                                                            letterSpacing: 0.0,
                                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ],
                                                                                                ),
                                                                                                FutureBuilder<List<MessagesRow>>(
                                                                                                  future: MessagesTable().queryRows(
                                                                                                    queryFn: (q) => q
                                                                                                        .eqOrNull(
                                                                                                          'chat',
                                                                                                          chatsItem.id,
                                                                                                        )
                                                                                                        .order('created_at'),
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
                                                                                                    List<MessagesRow> userMessagesRowList = snapshot.data!;

                                                                                                    return Container(
                                                                                                      decoration: BoxDecoration(),
                                                                                                      child: Padding(
                                                                                                        padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                                                        child: Row(
                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                          children: [
                                                                                                            if (userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.id != null)
                                                                                                              Flexible(
                                                                                                                child: FutureBuilder<List<UsersRow>>(
                                                                                                                  future: UsersTable().querySingleRow(
                                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                                      'id',
                                                                                                                      userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.byWhom,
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
                                                                                                                    List<UsersRow> rowUsersRowList = snapshot.data!;

                                                                                                                    final rowUsersRow = rowUsersRowList.isNotEmpty ? rowUsersRowList.first : null;

                                                                                                                    return Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Text(
                                                                                                                          '${rowUsersRow?.firstName}: ',
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                                                color: Color(0xFF3B82F6),
                                                                                                                                fontSize: 13.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                        Flexible(
                                                                                                                          child: Text(
                                                                                                                            valueOrDefault<String>(
                                                                                                                              userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.image != null && userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.image != '' ? 'Фотография' : userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.text,
                                                                                                                              '0',
                                                                                                                            ),
                                                                                                                            maxLines: 1,
                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                                  fontSize: 13.0,
                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                  useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                                                ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    );
                                                                                                                  },
                                                                                                                ),
                                                                                                              ),
                                                                                                            if (containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().isNotEmpty)
                                                                                                              Container(
                                                                                                                decoration: BoxDecoration(
                                                                                                                  color: Color(0xFF79AC2B),
                                                                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                                                                ),
                                                                                                                child: Align(
                                                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                  child: Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 2.0),
                                                                                                                    child: Text(
                                                                                                                      containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length < 100 ? containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length.toString() : '99',
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            fontFamily: 'Onest',
                                                                                                                            color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                                            fontSize: 11.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.bold,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                          ],
                                                                                                        ),
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                        if (chatsItem.isSupport ==
                                                                            true)
                                                                          FutureBuilder<
                                                                              List<GamesRow>>(
                                                                            future:
                                                                                GamesTable().querySingleRow(
                                                                              queryFn: (q) => q.eqOrNull(
                                                                                'id',
                                                                                chatsItem.isGame,
                                                                              ),
                                                                            ),
                                                                            builder:
                                                                                (context, snapshot) {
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
                                                                              List<GamesRow> containerGamesRowList = snapshot.data!;

                                                                              final containerGamesRow = containerGamesRowList.isNotEmpty ? containerGamesRowList.first : null;

                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  FFAppState().selectedChat = chatsItem.id;
                                                                                  FFAppState().readedMessages = functions.combineUnreadMessages(FFAppState().readedMessages.toList(), containerUnreadMessagesRowList.where((e) => e.chat == chatsItem.id).toList().map((e) => e.id).toList()).toList().cast<int>();
                                                                                  safeSetState(() {});
                                                                                  _model.readedMessages = functions.combineUnreadMessages(_model.readedMessages.toList(), containerUnreadMessagesRowList.where((e) => e.chat == chatsItem.id).toList().map((e) => e.id).toList()).toList().cast<int>();
                                                                                  safeSetState(() {});

                                                                                  context.pushNamed(
                                                                                    ChatSupportWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'me': serializeParam(
                                                                                        meUsersRow,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                      'chat': serializeParam(
                                                                                        chatsItem,
                                                                                        ParamType.SupabaseRow,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                },
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: Colors.white,
                                                                                    borderRadius: BorderRadius.only(
                                                                                      bottomLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      bottomRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == (containerChatsRowList.length - 1) ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topLeft: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                      topRight: Radius.circular(valueOrDefault<double>(
                                                                                        chatsIndex == 0 ? 12.0 : 0.0,
                                                                                        0.0,
                                                                                      )),
                                                                                    ),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        Container(
                                                                                          width: 40.0,
                                                                                          height: 40.0,
                                                                                          decoration: BoxDecoration(
                                                                                            color: Color(0x1F22C55E),
                                                                                            shape: BoxShape.circle,
                                                                                          ),
                                                                                          child: Icon(
                                                                                            FFIcons.kuserCircle,
                                                                                            color: Color(0xFF22C55E),
                                                                                            size: 24.0,
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Padding(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                                                                                            child: Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                Row(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                  children: [
                                                                                                    Row(
                                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                                      children: [
                                                                                                        Text(
                                                                                                          'Поддержка ПАДЕЛ',
                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                fontFamily: 'Onest',
                                                                                                                fontSize: 13.0,
                                                                                                                letterSpacing: 0.0,
                                                                                                                fontWeight: FontWeight.bold,
                                                                                                              ),
                                                                                                        ),
                                                                                                        Padding(
                                                                                                          padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 0.0, 0.0),
                                                                                                          child: Container(
                                                                                                            width: 14.0,
                                                                                                            height: 14.0,
                                                                                                            decoration: BoxDecoration(
                                                                                                              color: Color(0x1F22C55E),
                                                                                                              shape: BoxShape.circle,
                                                                                                            ),
                                                                                                            child: Icon(
                                                                                                              Icons.check_circle_outlined,
                                                                                                              color: Color(0xFF22C55E),
                                                                                                              size: 10.0,
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ],
                                                                                                    ),
                                                                                                    Text(
                                                                                                      functions.formatDateTimeChatHours(chatsItem.lastUpdate!),
                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                            color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                            fontSize: 12.0,
                                                                                                            letterSpacing: 0.0,
                                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ],
                                                                                                ),
                                                                                                FutureBuilder<List<MessagesRow>>(
                                                                                                  future: MessagesTable().queryRows(
                                                                                                    queryFn: (q) => q
                                                                                                        .eqOrNull(
                                                                                                          'chat',
                                                                                                          chatsItem.id,
                                                                                                        )
                                                                                                        .order('created_at'),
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
                                                                                                    List<MessagesRow> userMessagesRowList = snapshot.data!;

                                                                                                    return Container(
                                                                                                      decoration: BoxDecoration(),
                                                                                                      child: Padding(
                                                                                                        padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                                                        child: Row(
                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                          children: [
                                                                                                            if (userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.id != null)
                                                                                                              Flexible(
                                                                                                                child: FutureBuilder<List<UsersRow>>(
                                                                                                                  future: UsersTable().querySingleRow(
                                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                                      'id',
                                                                                                                      userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.byWhom,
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
                                                                                                                    List<UsersRow> rowUsersRowList = snapshot.data!;

                                                                                                                    final rowUsersRow = rowUsersRowList.isNotEmpty ? rowUsersRowList.first : null;

                                                                                                                    return Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Text(
                                                                                                                          '${userMessagesRowList.lastOrNull?.byWhom == meUsersRow?.id ? 'Вы' : 'Поддержка'}: ',
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                                                color: Color(0xFF22C55E),
                                                                                                                                fontSize: 13.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                        Flexible(
                                                                                                                          child: Text(
                                                                                                                            valueOrDefault<String>(
                                                                                                                              userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.image != null && userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.image != '' ? 'Фотография' : userMessagesRowList.where((e) => e.byWhom != null).toList().sortedList(keyOf: (e) => e.createdAt, desc: true).firstOrNull?.text,
                                                                                                                              '0',
                                                                                                                            ),
                                                                                                                            maxLines: 1,
                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                                  fontSize: 13.0,
                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                  useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                                                ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    );
                                                                                                                  },
                                                                                                                ),
                                                                                                              ),
                                                                                                            if (containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().isNotEmpty)
                                                                                                              Container(
                                                                                                                decoration: BoxDecoration(
                                                                                                                  color: Color(0xFF79AC2B),
                                                                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                                                                ),
                                                                                                                child: Align(
                                                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                  child: Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 2.0),
                                                                                                                    child: Text(
                                                                                                                      containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length < 100 ? containerUnreadMessagesRowList.where((e) => (e.chat == chatsItem.id) && !FFAppState().readedMessages.contains(e.id)).toList().length.toString() : '99',
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            fontFamily: 'Onest',
                                                                                                                            color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                                            fontSize: 11.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.bold,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                          ],
                                                                                                        ),
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                      ],
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.0),
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 8.0, 16.0, 16.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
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
                                                          context.pushNamed(
                                                              HomePageWidget
                                                                  .routeName);
                                                        },
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        2.0,
                                                                        12.0,
                                                                        2.0),
                                                                child: Icon(
                                                                  FFIcons
                                                                      .ktennisRacket,
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  size: 20.0,
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Главная',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        fontSize:
                                                                            10.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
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
                                                          context.pushNamed(
                                                              FindGameWidget
                                                                  .routeName);
                                                        },
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        2.0,
                                                                        12.0,
                                                                        2.0),
                                                                child: Icon(
                                                                  FFIcons
                                                                      .ktennis,
                                                                  color: Color(
                                                                      0xFF94969E),
                                                                  size: 20.0,
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Игры',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: Color(
                                                                            0xFF94969E),
                                                                        fontSize:
                                                                            10.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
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
                                                          context.pushNamed(
                                                              ShopPageWidget
                                                                  .routeName);
                                                        },
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Icon(
                                                                FFIcons.kshop,
                                                                color: Color(
                                                                    0xFF94969E),
                                                                size: 20.0,
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Магазин',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        fontSize:
                                                                            10.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        width: double.infinity,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF79AC2B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        2.0,
                                                                        12.0,
                                                                        2.0),
                                                                child: Icon(
                                                                  FFIcons
                                                                      .kdialog,
                                                                  color: Colors
                                                                      .white,
                                                                  size: 16.0,
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Text(
                                                                'Чаты',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'Onest',
                                                                      color: Color(
                                                                          0xFF79AC2B),
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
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
                                                          context.pushNamed(
                                                              ProfilePageWidget
                                                                  .routeName);
                                                        },
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Icon(
                                                                FFIcons
                                                                    .kuserCircle,
                                                                color: Color(
                                                                    0xFF94969E),
                                                                size: 20.0,
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Профиль',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Onest',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        fontSize:
                                                                            10.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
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
                  );
                },
              ),
            ),
          ),
        ));
  }
}
