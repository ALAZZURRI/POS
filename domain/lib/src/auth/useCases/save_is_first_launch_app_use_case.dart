import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../../base/usecase/io/base_output.dart';

part 'save_is_first_launch_app_use_case.freezed.dart';

@Injectable()
class SaveIsFirstLaunchAppUseCase extends BaseFutureUseCase<
    SaveIsFirstLaunchAppInput, SaveIsFirstLaunchAppOutput> {
  SaveIsFirstLaunchAppUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  Future<SaveIsFirstLaunchAppOutput> buildUseCase(
      SaveIsFirstLaunchAppInput input) async {
    await _repository.saveIsFirstLaunchApp(input.isFirstLaunchApp);

    return const SaveIsFirstLaunchAppOutput();
  }
}

@freezed
class SaveIsFirstLaunchAppInput extends BaseInput
    with _$SaveIsFirstLaunchAppInput {
  const factory SaveIsFirstLaunchAppInput({
    required bool isFirstLaunchApp,
  }) = _SaveIsFirstLaunchAppInput;
}

@freezed
class SaveIsFirstLaunchAppOutput extends BaseOutput
    with _$SaveIsFirstLaunchAppOutput {
  const SaveIsFirstLaunchAppOutput._();

  const factory SaveIsFirstLaunchAppOutput() = _SaveIsFirstLaunchAppOutput;
}
