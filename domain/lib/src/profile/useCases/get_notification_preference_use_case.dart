import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_notification_preference_use_case.freezed.dart';

@Injectable()
class GetAppNotificationPreferenceUseCase extends BaseFutureUseCase<
    GetAppNotificationPreferenceInput, GetAppNotificationPreferenceOutput> {
  const GetAppNotificationPreferenceUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<GetAppNotificationPreferenceOutput> buildUseCase(
      GetAppNotificationPreferenceInput input) async {
    final result = await _repository.getNotificationPreference();
    return GetAppNotificationPreferenceOutput(result!);
  }
}

@freezed
class GetAppNotificationPreferenceInput extends BaseInput
    with _$GetAppNotificationPreferenceInput {
  const factory GetAppNotificationPreferenceInput() =
      _GetAppNotificationPreferenceInput;
}

@freezed
class GetAppNotificationPreferenceOutput extends BaseOutput
    with _$GetAppNotificationPreferenceOutput {
  const GetAppNotificationPreferenceOutput._();

  const factory GetAppNotificationPreferenceOutput(
          NotificationPreferenceEntity notificationPreferenceEntity) =
      _GetAppNotificationPreferenceOutput;
}
