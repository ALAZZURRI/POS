import 'dart:io';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../data.dart';
import '../../../communities/models/remote_community_members_model.dart';
import '../../../communities/models/remote_community_model.dart';
import '../../../communities/models/remote_requests_community_model.dart';
import '../../../events/models/remote_event_attendees_model.dart';
import '../../../events/models/remote_event_model.dart';
import '../../../lookups/models/remote_interest_model.dart';
import '../../../lookups/models/remote_skill_model.dart';
import '../../../posts/models/remote_comment_model.dart';
import '../../../posts/models/remote_like_model.dart';
import '../../../posts/models/remote_post_model.dart';
import '../../../profile/models/remote_notification_preference_model.dart';
import '../../../profile/models/remote_profile_model.dart';
import '../../../recognitions/models/remote_recognition_type_model.dart';
import '../../../recognitions/models/remote_recognitions_model.dart';
import 'auth_app_server_api_client.dart';

@LazySingleton()
class AppApiService {
  AppApiService(this._noneAuthAppServerApiClient, this._authAppServerApiClient);

  final NoneAuthAppServerApiClient _noneAuthAppServerApiClient;
  final AuthAppServerApiClient _authAppServerApiClient;

  Future<DataResponse<ApiAuthResponseData>?> login({
    required String email,
    required String password,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Authentication/login',
      body: {
        'email': email,
        'password': password,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<ApiAuthResponseData>?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Authentication/changePassword',
      body: {
        'email': 'ahmadrahahleh091@gmail.com',
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<ApiAuthResponseData2>?> sendOTP(
      {required String email}) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Authentication/sendOTP',
      body: {'email': email},
      decoder: (json) =>
          ApiAuthResponseData2.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<ApiAuthResponseData>?> verifyToken({
    required String email,
    required String token,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Authentication/verifyToken',
      body: {
        'email': email,
        'token': token,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<ApiAuthResponseData>?> forgetPassword({
    required String email,
    required String password,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Authentication/forgetPassword',
      body: {
        'email': email,
        'password': password,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteEventModel>?> getEventsList({
    required int pageNumber,
    required int? pageSize,
    String? title,
    String? countryId,
    String? userId,
    String? cityId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Event/getEvents',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'title': title,
        'countryId': countryId,
        'userId': userId,
        'cityId': cityId
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteEventModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteCommunityModel>?> getCommunitiesList({
    required int pageNumber,
    required int? pageSize,
    String? title,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/getCommunitiesForUser',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'title': title,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteCommunityModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteCommunityModel>?> GetCommunitiesFoundedByUser({
    required int pageNumber,
    required int? pageSize,
    String? title,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/getCommunitiesFoundedByUser',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'title': title,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteCommunityModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemotePostModel>?> getPostsList({
    required int pageNumber,
    required int? pageSize,
    String? content,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Post/getPosts',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'content': content,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) => RemotePostModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> addComment(
      {required String postId, required String content}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Post/addComment',
      body: {'postId': postId, 'content': content},
    );
  }

  Future<DataListResponse<RemoteCommentModel>?> getComments({
    required int pageNumber,
    required int? pageSize,
    required String? postId,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Post/getComments',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'postId': postId,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteCommentModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> addLike({required String postId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Post/addLike',
      body: {'postId': postId, 'userId': ''},
    );
  }

  Future<DataListResponse<RemoteLikeModel>?> getLikes({
    required int pageNumber,
    required int? pageSize,
    required String? postId,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Post/getLikes',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'postId': postId,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) => RemoteLikeModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteEventAttendeesModel>?> getEventAttendeesById(
      {required int pageNumber, required int? pageSize, String? eventId}) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Event/eventAttendees',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'eventId': eventId
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteEventAttendeesModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> enrollEvent(
      {required String eventId, required String userId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Event/enrollEvent',
      body: {
        'eventId': eventId,
        'userId': userId,
      },
    );
  }

  Future<DataResponse<Object>?> leaveFromEvent(
      {required String eventId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Event/leaveFromEvent',
      queryParameters: {
        'EventId': eventId,
      },
    );
  }

  Future<DataListResponse<RemoteCommunityMembersModel>?> getCommunityMembers(
      {required int pageNumber,
      required int? pageSize,
      required String communityId}) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/communityMembers',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'communityId': communityId
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteCommunityMembersModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> sendJoinRequestCommunity(
      {required String communityId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/sendJoinRequest',
      body: {
        'communityId': communityId,
      },
    );
  }

  Future<DataResponse<Object>?> leaveFromCommunity(
      {required String communityId, required String userId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/leaveFromCommunity',
      queryParameters: {
        'CommunityId': communityId,
        'UserId': userId,
      },
    );
  }

  Future<DataResponse<Object>?> reviewRequest(
      {required String requestId, required int requestStatus}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/reviewRequest',
      queryParameters: {
        'requestId': requestId,
        'requestStatus': requestStatus,
      },
    );
  }

  Future<DataResponse<Object>?> cancelJoinRequest(
      {required String requestId}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/cancelJoinRequest',
      queryParameters: {'requestId': requestId},
    );
  }

  Future<DataResponse<Object>?> changeCommunitystatus({
    required String id,
    required int state,
  }) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Communities/changeCommunitystatus',
      queryParameters: {'id': id, 'state': state},
    );
  }

  Future<DataListResponse<RemoteRequestsCommunityModel>?>
      getOwnerRequestsCommunity(
          {required int pageNumber,
          required int? pageSize,
          required String userId}) {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: '/Communities/ownerRequestsCommunity',
      queryParameters: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'userId': userId
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteRequestsCommunityModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteRequestsCommunityModel>?>
      getMyRequestsCommunity(
          {required int pageNumber,
          required int? pageSize,
          required String userId}) {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: '/Communities/myRequestsCommunity',
      queryParameters: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'userId': userId
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteRequestsCommunityModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> createCommunity(
      {required String title,
      required String about,
      required File coverImage,
      required File logoImage}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.post,
        path: '/Communities/createCommunity',
        body: FormData.fromMap({
          'Title': title,
          'About': about,
          'CoverImage': await MultipartFile.fromFile(coverImage.path,
              filename: coverImage.path.split('/').last),
          'LogoImage': await MultipartFile.fromFile(logoImage.path,
              filename: logoImage.path.split('/').last),
        }));
  }

  Future<DataResponse<Object>?> editCommunity(
      {required String id,
      required String title,
      required String about,
      required File coverImage,
      required File logoImage}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.put,
        path: '/Communities/editCommunity/${id}',
        body: FormData.fromMap({
          'Title': title,
          'About': about,
          'CoverImage': await MultipartFile.fromFile(coverImage.path,
              filename: coverImage.path.split('/').last),
          'LogoImage': await MultipartFile.fromFile(logoImage.path,
              filename: logoImage.path.split('/').last),
        }));
  }

  Future<DataResponse<RemoteProfileModel>?> getUserProfile(
      {required String id}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.get,
        path: '/Profile/getUserProfile/${id}',
        decoder: (json) =>
            RemoteProfileModel.fromJson(json as Map<String, dynamic>));
  }

  Future<DataResponse<Object>?> editProfile(
      {required String id, required Object profileData}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.put,
        path: '/Profile/editProfile/${id}',
        body: profileData,
        decoder: (json) => RemoteRequestsCommunityModel.fromJson(
            json as Map<String, dynamic>));
  }

  Future<DataResponse<Object>?> manageUserSkills(
      {required List<String> skillsIds}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Profile/manageUserSkills',
      body: {'skillsIds': skillsIds},
    );
  }

  Future<DataResponse<Object>?> manageUserInterest(
      {required List<String> interestsIds}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Profile/manageUserInterest',
      body: {'interestsIds': interestsIds},
    );
  }

  Future<DataResponse<Object>?> updateAppNotificationPreference(
      {required bool isEnabled}) async {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Profile/updateAppNotificationPreference',
      queryParameters: {'isEnabled': isEnabled},
    );
  }

  Future<DataResponse<RemoteNotificationPreferenceModel>?>
      getNotificationPreference() async {
    return _authAppServerApiClient.request(
        method: RestMethod.post,
        path: '/Profile/getNotificationPreference',
        decoder: (json) => RemoteNotificationPreferenceModel.fromJson(
            json as Map<String, dynamic>));
  }

  Future<DataResponse<Object>?> createPost(
      {required String content,
      required int privacySetting,
      required String location,
      required Object? image}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.post,
        path: '/Post/createPost',
        body: FormData.fromMap({
          'Content': content,
          'PrivacySetting': privacySetting,
          'Location': location,
          'Image': image,
        }));
  }

  Future<DataResponse<Object>?> editPost(
      {required String id,
      required String content,
      required int privacySetting,
      required String location,
      required Object? image}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.post,
        path: '/Post/editPost/${id}',
        body: FormData.fromMap({
          'Content': content,
          'PrivacySetting': privacySetting,
          'Location': location,
          'Image': image,
        }));
  }

  Future<DataResponse<Object>?> deletePost({required String id}) async {
    return _authAppServerApiClient.request(
        method: RestMethod.delete, path: '/Post/deletePost/${id}');
  }

  Future<DataListResponse<RemoteSkillModel>?> getSkills() {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: '/UserManagement/getSkills',
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteSkillModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteInterestModel>?> getInterest() {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: '/UserManagement/getInterest',
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteInterestModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteRecognitionModel>?> getMyRecognitionsList({
    required int pageNumber,
    required int? pageSize,
    String? userId,
  }) {
    return _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/Recognitions/myRecognitions',
      body: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'userId': userId,
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteRecognitionModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<RemoteRecognitionTypeModel>?>
      getRecognitionTypesList() {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: '/Recognitions/getRecognitionTypes',
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          RemoteRecognitionTypeModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataResponse<Object>?> addRecognition({
    required String userId,
    required String message,
    required String recognitionTypeId,
    String? amount,
  }) async {
    return _authAppServerApiClient.request(
        method: RestMethod.post,
        path: '/Recognitions/addRecognition',
        body: FormData.fromMap({
          'userId': userId,
          'message': message,
          'RecognitionTypeId': recognitionTypeId,
          'amount': amount,
        }));
  }
}
