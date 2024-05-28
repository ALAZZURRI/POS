import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'update_app_notification_preference_use_case.freezed.dart';

@Injectable()
class UpdateAppNotificationPreferenceUseCase
    extends BaseFutureUseCase<UpdateAppNotificationPreferenceInput, UpdateAppNotificationPreferenceOutput> {
  const UpdateAppNotificationPreferenceUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<UpdateAppNotificationPreferenceOutput> buildUseCase(
      UpdateAppNotificationPreferenceInput input) async {
    await _repository.updateAppNotificationPreferenceAsync(isEnabled:input.isEnabled);

    return const UpdateAppNotificationPreferenceOutput();
  }
}

@freezed
class UpdateAppNotificationPreferenceInput extends BaseInput with _$UpdateAppNotificationPreferenceInput {
  const factory UpdateAppNotificationPreferenceInput({required bool isEnabled}) = _UpdateAppNotificationPreferenceInput;
}

@freezed
class UpdateAppNotificationPreferenceOutput extends BaseOutput with _$UpdateAppNotificationPreferenceOutput {
  const UpdateAppNotificationPreferenceOutput._();

  const factory UpdateAppNotificationPreferenceOutput() = _UpdateAppNotificationPreferenceOutput;
}
