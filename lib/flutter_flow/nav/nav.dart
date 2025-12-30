import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? StartPageWidget() : RegPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? StartPageWidget() : RegPageWidget(),
          routes: [
            FFRoute(
              name: OnBoardWidget.routeName,
              path: OnBoardWidget.routePath,
              builder: (context, params) => OnBoardWidget(),
            ),
            FFRoute(
              name: ProfilePageWidget.routeName,
              path: ProfilePageWidget.routePath,
              builder: (context, params) => ProfilePageWidget(),
            ),
            FFRoute(
              name: ProfileCompWidget.routeName,
              path: ProfileCompWidget.routePath,
              builder: (context, params) => ProfileCompWidget(
                user: params.getParam<UsersRow>(
                  'user',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: GameCreatedWidget.routeName,
              path: GameCreatedWidget.routePath,
              builder: (context, params) => GameCreatedWidget(
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: PaidNoConnectionWidget.routeName,
              path: PaidNoConnectionWidget.routePath,
              builder: (context, params) => PaidNoConnectionWidget(),
            ),
            FFRoute(
              name: PaidFalseWidget.routeName,
              path: PaidFalseWidget.routePath,
              builder: (context, params) => PaidFalseWidget(),
            ),
            FFRoute(
              name: NoInternetWidget.routeName,
              path: NoInternetWidget.routePath,
              builder: (context, params) => NoInternetWidget(),
            ),
            FFRoute(
              name: ChooseCourtWidget.routeName,
              path: ChooseCourtWidget.routePath,
              builder: (context, params) => ChooseCourtWidget(),
            ),
            FFRoute(
              name: HomePageWidget.routeName,
              path: HomePageWidget.routePath,
              builder: (context, params) => HomePageWidget(
                game: params.getParam(
                  'game',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: CreateGameFirstWidget.routeName,
              path: CreateGameFirstWidget.routePath,
              builder: (context, params) => CreateGameFirstWidget(),
            ),
            FFRoute(
              name: CreateGameSecondWidget.routeName,
              path: CreateGameSecondWidget.routePath,
              builder: (context, params) => CreateGameSecondWidget(
                dateTime: params.getParam(
                  'dateTime',
                  ParamType.DateTime,
                ),
                court: params.getParam<CourtRow>(
                  'court',
                  ParamType.SupabaseRow,
                ),
                day: params.getParam(
                  'day',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: CreateGameThirdWidget.routeName,
              path: CreateGameThirdWidget.routePath,
              builder: (context, params) => CreateGameThirdWidget(
                dateTime: params.getParam(
                  'dateTime',
                  ParamType.DateTime,
                ),
                isPublic: params.getParam(
                  'isPublic',
                  ParamType.bool,
                ),
                court: params.getParam<CourtRow>(
                  'court',
                  ParamType.SupabaseRow,
                ),
                day: params.getParam(
                  'day',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: CreateGameFourthWidget.routeName,
              path: CreateGameFourthWidget.routePath,
              builder: (context, params) => CreateGameFourthWidget(
                dateTime: params.getParam(
                  'dateTime',
                  ParamType.DateTime,
                ),
                isPublic: params.getParam(
                  'isPublic',
                  ParamType.bool,
                ),
                lvl: params.getParam(
                  'lvl',
                  ParamType.String,
                ),
                lvlDigitals: params.getParam(
                  'lvlDigitals',
                  ParamType.String,
                ),
                court: params.getParam<CourtRow>(
                  'court',
                  ParamType.SupabaseRow,
                ),
                day: params.getParam(
                  'day',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: ReserveCourtFirstWidget.routeName,
              path: ReserveCourtFirstWidget.routePath,
              builder: (context, params) => ReserveCourtFirstWidget(),
            ),
            FFRoute(
              name: ReserveCourtSecondWidget.routeName,
              path: ReserveCourtSecondWidget.routePath,
              builder: (context, params) => ReserveCourtSecondWidget(
                dateTime: params.getParam(
                  'dateTime',
                  ParamType.DateTime,
                ),
                court: params.getParam<CourtRow>(
                  'court',
                  ParamType.SupabaseRow,
                ),
                duration: params.getParam(
                  'duration',
                  ParamType.int,
                ),
                day: params.getParam(
                  'day',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: ReserveCourtThirdWidget.routeName,
              path: ReserveCourtThirdWidget.routePath,
              builder: (context, params) => ReserveCourtThirdWidget(
                dateTime: params.getParam(
                  'dateTime',
                  ParamType.DateTime,
                ),
                duration: params.getParam(
                  'duration',
                  ParamType.int,
                ),
                court: params.getParam<CourtRow>(
                  'court',
                  ParamType.SupabaseRow,
                ),
                day: params.getParam(
                  'day',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: CourtReservedWidget.routeName,
              path: CourtReservedWidget.routePath,
              builder: (context, params) => CourtReservedWidget(
                reserve: params.getParam<CourtReservesRow>(
                  'reserve',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: MyGamesWidget.routeName,
              path: MyGamesWidget.routePath,
              builder: (context, params) => MyGamesWidget(),
            ),
            FFRoute(
              name: FindGameWidget.routeName,
              path: FindGameWidget.routePath,
              builder: (context, params) => FindGameWidget(),
            ),
            FFRoute(
              name: TournamentsPageWidget.routeName,
              path: TournamentsPageWidget.routePath,
              builder: (context, params) => TournamentsPageWidget(),
            ),
            FFRoute(
              name: GamePageWidget.routeName,
              path: GamePageWidget.routePath,
              builder: (context, params) => GamePageWidget(
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: GameScoreWidget.routeName,
              path: GameScoreWidget.routePath,
              builder: (context, params) => GameScoreWidget(
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: GameScoreEndedWidget.routeName,
              path: GameScoreEndedWidget.routePath,
              builder: (context, params) => GameScoreEndedWidget(
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: StartPageWidget.routeName,
              path: StartPageWidget.routePath,
              builder: (context, params) => StartPageWidget(),
            ),
            FFRoute(
              name: RegPageWidget.routeName,
              path: RegPageWidget.routePath,
              builder: (context, params) => RegPageWidget(),
            ),
            FFRoute(
              name: RegPageCopyWidget.routeName,
              path: RegPageCopyWidget.routePath,
              builder: (context, params) => RegPageCopyWidget(),
            ),
            FFRoute(
              name: CreateClubWidget.routeName,
              path: CreateClubWidget.routePath,
              builder: (context, params) => CreateClubWidget(),
            ),
            FFRoute(
              name: ShopPageWidget.routeName,
              path: ShopPageWidget.routePath,
              builder: (context, params) => ShopPageWidget(
                isAbonement: params.getParam(
                  'isAbonement',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
              name: ChatsPageWidget.routeName,
              path: ChatsPageWidget.routePath,
              builder: (context, params) => ChatsPageWidget(),
            ),
            FFRoute(
              name: Chat2PeopleWidget.routeName,
              path: Chat2PeopleWidget.routePath,
              builder: (context, params) => Chat2PeopleWidget(
                me: params.getParam<UsersRow>(
                  'me',
                  ParamType.SupabaseRow,
                ),
                partner: params.getParam<UsersRow>(
                  'partner',
                  ParamType.SupabaseRow,
                ),
                chat: params.getParam<ChatsRow>(
                  'chat',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: CreateInventoryWidget.routeName,
              path: CreateInventoryWidget.routePath,
              builder: (context, params) => CreateInventoryWidget(),
            ),
            FFRoute(
              name: CreateMerchWidget.routeName,
              path: CreateMerchWidget.routePath,
              builder: (context, params) => CreateMerchWidget(),
            ),
            FFRoute(
              name: ChatGameWidget.routeName,
              path: ChatGameWidget.routePath,
              builder: (context, params) => ChatGameWidget(
                me: params.getParam<UsersRow>(
                  'me',
                  ParamType.SupabaseRow,
                ),
                chat: params.getParam<ChatsRow>(
                  'chat',
                  ParamType.SupabaseRow,
                ),
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: ClubChatsPageWidget.routeName,
              path: ClubChatsPageWidget.routePath,
              builder: (context, params) => ClubChatsPageWidget(),
            ),
            FFRoute(
              name: ChatClubWidget.routeName,
              path: ChatClubWidget.routePath,
              builder: (context, params) => ChatClubWidget(
                me: params.getParam<UsersRow>(
                  'me',
                  ParamType.SupabaseRow,
                ),
                chat: params.getParam<ChatsRow>(
                  'chat',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: NotificationSettingsWidget.routeName,
              path: NotificationSettingsWidget.routePath,
              builder: (context, params) => NotificationSettingsWidget(
                user: params.getParam<UsersRow>(
                  'user',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: ActivityHistoryWidget.routeName,
              path: ActivityHistoryWidget.routePath,
              builder: (context, params) => ActivityHistoryWidget(
                user: params.getParam<UsersRow>(
                  'user',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: NewRoleEmployeePageWidget.routeName,
              path: NewRoleEmployeePageWidget.routePath,
              builder: (context, params) => NewRoleEmployeePageWidget(
                user: params.getParam<UsersRow>(
                  'user',
                  ParamType.SupabaseRow,
                ),
                club: params.getParam<ClubsRow>(
                  'club',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: NewRoleTrainerPageWidget.routeName,
              path: NewRoleTrainerPageWidget.routePath,
              builder: (context, params) => NewRoleTrainerPageWidget(
                user: params.getParam<UsersRow>(
                  'user',
                  ParamType.SupabaseRow,
                ),
                club: params.getParam<ClubsRow>(
                  'club',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: QrCodeScannerWidget.routeName,
              path: QrCodeScannerWidget.routePath,
              builder: (context, params) => QrCodeScannerWidget(),
            ),
            FFRoute(
              name: ScansHistoryWidget.routeName,
              path: ScansHistoryWidget.routePath,
              builder: (context, params) => ScansHistoryWidget(),
            ),
            FFRoute(
              name: EmployeeProfilePageWidget.routeName,
              path: EmployeeProfilePageWidget.routePath,
              builder: (context, params) => EmployeeProfilePageWidget(),
            ),
            FFRoute(
              name: EmployeeChatsWidget.routeName,
              path: EmployeeChatsWidget.routePath,
              builder: (context, params) => EmployeeChatsWidget(),
            ),
            FFRoute(
              name: IsTrainerHomePageWidget.routeName,
              path: IsTrainerHomePageWidget.routePath,
              builder: (context, params) => IsTrainerHomePageWidget(),
            ),
            FFRoute(
              name: ProfilePageCopyWidget.routeName,
              path: ProfilePageCopyWidget.routePath,
              builder: (context, params) => ProfilePageCopyWidget(),
            ),
            FFRoute(
              name: IsTrainerChatsPageWidget.routeName,
              path: IsTrainerChatsPageWidget.routePath,
              builder: (context, params) => IsTrainerChatsPageWidget(),
            ),
            FFRoute(
              name: IsTrainerClubChatsPageWidget.routeName,
              path: IsTrainerClubChatsPageWidget.routePath,
              builder: (context, params) => IsTrainerClubChatsPageWidget(),
            ),
            FFRoute(
              name: IsTrainerProfilePageWidget.routeName,
              path: IsTrainerProfilePageWidget.routePath,
              builder: (context, params) => IsTrainerProfilePageWidget(),
            ),
            FFRoute(
              name: RegPageCopyCopyWidget.routeName,
              path: RegPageCopyCopyWidget.routePath,
              builder: (context, params) => RegPageCopyCopyWidget(),
            ),
            FFRoute(
              name: ChatSupportWidget.routeName,
              path: ChatSupportWidget.routePath,
              builder: (context, params) => ChatSupportWidget(
                me: params.getParam<UsersRow>(
                  'me',
                  ParamType.SupabaseRow,
                ),
                chat: params.getParam<ChatsRow>(
                  'chat',
                  ParamType.SupabaseRow,
                ),
              ),
            ),
            FFRoute(
              name: GamePageEndedWidget.routeName,
              path: GamePageEndedWidget.routePath,
              builder: (context, params) => GamePageEndedWidget(
                game: params.getParam<GamesRow>(
                  'game',
                  ParamType.SupabaseRow,
                ),
              ),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/regPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/__(1).png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
