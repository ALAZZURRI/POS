import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/io/base_input.dart';
import '../../base/usecase/io/base_output.dart';
import '../../base/usecase/sync/base_sync_use_case.dart';

part 'is_first_launch_app_use_case.freezed.dart';

@Injectable()
class IsFirstLaunchAppUseCase
    extends BaseSyncUseCase<IsFirstLaunchAppInput, IsFirstLaunchAppOutput> {
  const IsFirstLaunchAppUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  IsFirstLaunchAppOutput buildUseCase(IsFirstLaunchAppInput input) {
    return IsFirstLaunchAppOutput(isFirstLaunchApp: _repository.isFirstLaunchApp);
  }
}

@freezed
class IsFirstLaunchAppInput extends BaseInput with _$IsFirstLaunchAppInput {
  const factory IsFirstLaunchAppInput() = _IsFirstLaunchAppInput;
}

@freezed
class IsFirstLaunchAppOutput extends BaseOutput with _$IsFirstLaunchAppOutput {
  const IsFirstLaunchAppOutput._();

  const factory IsFirstLaunchAppOutput({
    @Default(false) bool isFirstLaunchApp,
  }) = _IsFirstLaunchAppOutput;
}
