import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

@LazySingleton(as: BaseRouteInfoMapper)
class AppRouteInfoMapper extends BaseRouteInfoMapper {
  @override
  PageRouteInfo map(AppRouteInfo appRouteInfo) {
    return appRouteInfo.when(
      login: () => const LoginRoute(),
      onboard: () => const OnboardRoute(),
      main: () => const MainRoute(),
      home: () => const HomeRoute(),
      events: () => const EventsRoute(),
      communities: () => const CommunitiesRoute(),
      leaderboard: () => const LeaderboardRoute(),
      mainProfile: () => const MainProfileRoute(),
      hub: () => const HubRoute(),
      communityDetails: (communityEntity) =>
          CommunityDetailsRoute(communityEntity: communityEntity),
      createCommunity: () => const CreateCommunityRoute(),
      editCommunity: () => const EditCommunityRoute(),
      communityMembers: (communityEntity) =>
          CommunityMembersRoute(communityEntity: communityEntity),
      myCommunities: () => const MyCommunitiesRoute(),
      myRequestsCommunities: () => const MyRequestsCommunitiesRoute(),
      eventsDetails: (eventEntity) =>
          EventsDetailsRoute(eventEntity: eventEntity),
      myEvents: () => const MyEventsRoute(),
      createPassword: (email) => CreatePasswordRoute(email: email),
      forgetPassword: () => const ForgetPasswordRoute(),
      verifyAccount: (email) => VerifyOtpRoute(email: email),
      notifications: () => const NotificationsRoute(),
      createPost: () => const CreatePostRoute(),
      editPost: () => const EditPostRoute(),
      myPosts: () => const MyPostsRoute(),
      myRequests: () => const MyRequestsRoute(),
      postsDetails: (postEntity) => PostsDetailsRoute(postEntity: postEntity),
      posts: () => const PostsRoute(),
      changePassword: () => const ChangePasswordRoute(),
      editProfile: (profileEntity) => EditProfileRoute(profile: profileEntity),
      editSkills: (skills) => EditSkillsRoute(skills: skills),
      editInterests: (interests) => EditInterrestsRoute(interrests: interests),
      profile: (userId) => ProfileRoute(userId: userId),
      search: () => const SearchRoute(),
      settings: () => const SettingsRoute(),
      myActivity: () => const MyActivityRoute(),
      myRecognitions: (userId) => MyRecognitionsRoute(userId: userId),
      myCareer: () => const MyCareerRoute(),
      challenges: () => const ChallengesRoute(),
      polls: () => const PollsRoute(),
      quizzes: () => const QuizzesRoute(),
      challengeDetails: () => const ChallengeDetailsRoute(),
      challengesList: () => const ChallengesListRoute(),
      myChallenges: () => const MyChallengesRoute(),
      createChallenge: () => const CreateChallengeRoute(),
      editChallenge: () => const EditChallengeRoute(),
    );
  }
}
