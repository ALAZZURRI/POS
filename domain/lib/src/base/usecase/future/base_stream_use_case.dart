import 'package:shared/shared.dart';

import '../base_use_case.dart';
import '../io/base_input.dart';
import '../io/base_output.dart';

abstract class BaseStreamUseCase<Input extends BaseInput,
    Output extends BaseOutput> extends BaseUseCase<Input, Stream<Output>> {
  const BaseStreamUseCase();

  @override
  Stream<Output> buildUseCase(Input input);

  Stream<Output> execute(Input input, {bool isInitialLoad = false}) async* {
    try {
      if (LogConfig.enableLogUseCaseInput) {
        logD('StreamUseCase Input: $input');
      }

      await for (final output in buildUseCase(input)) {
        if (LogConfig.enableLogUseCaseOutput) {
          logD('StreamUseCase Output: $output');
        }
        yield output;
      }
    } catch (e) {
      if (LogConfig.enableLogUseCaseError) {
        logE('StreamUseCase Error: $e');
      }

      throw e is AppException ? e : AppUncaughtException(e);
    }
  }
}
