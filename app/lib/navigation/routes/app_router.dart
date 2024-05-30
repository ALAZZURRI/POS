import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

// ignore_for_file:prefer-single-widget-per-file
@AutoRouterConfig(
  replaceInRouteName: 'Screen,Route',
)
@LazySingleton()
class AppRouter extends $AppRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: OnboardRoute.page),
        AutoRoute(
            page: MainRoute.page,
            initial: true,
            guards: [
              RouteGuard(GetIt.instance.get<IsLoggedInUseCase>(),
                  GetIt.instance.get<IsFirstLaunchAppUseCase>())
            ],
            path: '/',
            // Replace buildTitle with your actual title-building function
            children: [
              AutoRoute(page: HomeRoute.page, initial: false),
              AutoRoute(page: CommunitiesRoute.page),
              AutoRoute(page: LeaderboardRoute.page),
              AutoRoute(page: HubRoute.page),
            ]),
        AutoRoute(page: EventsRoute.page),
        AutoRoute(page: MainProfileRoute.page),
        AutoRoute(page: MyRequestsRoute.page),
        AutoRoute(page: CommunityDetailsRoute.page),
        AutoRoute(page: CreateCommunityRoute.page),
        AutoRoute(page: EditCommunityRoute.page),
        AutoRoute(page: CommunityMembersRoute.page),
        AutoRoute(page: MyCommunitiesRoute.page),
        AutoRoute(page: MyRequestsCommunitiesRoute.page),
        AutoRoute(page: EventsDetailsRoute.page),
        AutoRoute(page: MyEventsRoute.page),
        AutoRoute(page: EventsRoute.page),
        AutoRoute(page: CreatePasswordRoute.page),
        AutoRoute(
            page: ForgetPasswordRoute.page, keepHistory: true, fullMatch: true),
        AutoRoute(page: VerifyOtpRoute.page),
        AutoRoute(page: NotificationsRoute.page),
        AutoRoute(page: CreatePostRoute.page),
        AutoRoute(page: EditPostRoute.page),
        AutoRoute(page: MyPostsRoute.page),
        AutoRoute(page: PostsDetailsRoute.page),
        AutoRoute(page: PostsRoute.page),
        AutoRoute(page: ChangePasswordRoute.page),
        AutoRoute(page: EditInterrestsRoute.page),
        AutoRoute(page: EditProfileRoute.page),
        AutoRoute(page: EditSkillsRoute.page),
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: SearchRoute.page),
        AutoRoute(page: SettingsRoute.page),
        AutoRoute(page: MyActivityRoute.page),
        AutoRoute(page: MyCareerRoute.page),
        AutoRoute(page: MyRecognitionsRoute.page),
        AutoRoute(page: ChallengesRoute.page),
        AutoRoute(page: QuizzesRoute.page),
        AutoRoute(page: PollsRoute.page),
        AutoRoute(
          page: ChallengesRoute.page,
        ),
        AutoRoute(page: ChallengeDetailsRoute.page),
        AutoRoute(page: ChallengesListRoute.page),
        AutoRoute(page: MyChallengesRoute.page),
        AutoRoute(
          page: CreateChallengeRoute.page,
          title: (context, data) => S.current.create_challenge_lable,
        ),
        AutoRoute(page: EditChallengeRoute.page),
      ];
}
