import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain.dart';

part 'app_route_info.freezed.dart';

/// page
@freezed
class AppRouteInfo with _$AppRouteInfo {
  const factory AppRouteInfo.login() = _Login;
  const factory AppRouteInfo.onboard() = _Onboard;
  const factory AppRouteInfo.main() = _Main;
  const factory AppRouteInfo.home() = _Home;
  const factory AppRouteInfo.events() = _Events;
  const factory AppRouteInfo.communities() = _Communities;
  const factory AppRouteInfo.leaderboard() = _Leaderboard;
  const factory AppRouteInfo.mainProfile() = _MainProfile;
  const factory AppRouteInfo.hub() = _Hub;
  const factory AppRouteInfo.myActivity() = _MyActivity;
  const factory AppRouteInfo.myRecognitions(String userId) = _myRecognitions;
  const factory AppRouteInfo.myCareer() = _MyCareer;
  const factory AppRouteInfo.myRequests() = _MyRequests;
  const factory AppRouteInfo.communityDetails(CommunityEntity communityEntity) =
      _CommunityDetails;
  const factory AppRouteInfo.createCommunity() = _CreateCommunity;
  const factory AppRouteInfo.editCommunity() = _EditCommunity;
    const factory AppRouteInfo.communityMembers(CommunityEntity communityEntity) = _CommunityMembers;

  const factory AppRouteInfo.myCommunities() = _MyCommunities;
  const factory AppRouteInfo.myRequestsCommunities() = _MyRequestsCommunities;
  const factory AppRouteInfo.eventsDetails(EventEntity eventEntity) =
      _EventsDetails;
  const factory AppRouteInfo.myEvents() = _MyEvents;
  const factory AppRouteInfo.createPassword(String email) = _CreatePassword;
  const factory AppRouteInfo.forgetPassword() = _ForgetPassword;
  const factory AppRouteInfo.verifyAccount(String email) = _VerifyAccount;
  const factory AppRouteInfo.notifications() = _Notifications;
  const factory AppRouteInfo.createPost() = _CreatePost;
  const factory AppRouteInfo.editPost() = _EditPost;
  const factory AppRouteInfo.myPosts() = _MyPosts;
  const factory AppRouteInfo.postsDetails(PostEntity postEntity) =
      _PostsDetails;
  const factory AppRouteInfo.posts() = _Posts;
  const factory AppRouteInfo.changePassword() = _ChangePassword;
  const factory AppRouteInfo.editInterests(List<InterestEntity> interests) =
      _EditInterests;
  const factory AppRouteInfo.editProfile(ProfileEntity profileEntity) =
      _EditProfile;
  const factory AppRouteInfo.editSkills(List<SkillEntity> skills) = _EditSkills;
  const factory AppRouteInfo.profile(String userId) = _Profile;
  const factory AppRouteInfo.search() = _Search;
  const factory AppRouteInfo.settings() = _Settings;
  const factory AppRouteInfo.challenges() = _Challenges;
  const factory AppRouteInfo.polls() = _Polls;
  const factory AppRouteInfo.quizzes() = _Quizzes;
  const factory AppRouteInfo.challengeDetails() = _ChallengeDetails;
  const factory AppRouteInfo.challengesList() = _ChallengesList;
  const factory AppRouteInfo.myChallenges() = _MyChallenges;
  const factory AppRouteInfo.createChallenge() = _CreateChallenge;
  const factory AppRouteInfo.editChallenge() = _EditChallenge;
}
