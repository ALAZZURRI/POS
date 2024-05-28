import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'edit_post_use_case.freezed.dart';

@Injectable()
class EditPostUseCase extends BaseFutureUseCase<EditPostInput, EditPostOutput> {
  const EditPostUseCase(this._repository);

  final PostsRepository _repository;

  @protected
  @override
  Future<EditPostOutput> buildUseCase(EditPostInput input) async {
    await _repository.editPost(
        id: input.id,
        content: input.content,
        location: input.location,
        privacySetting: input.privacySetting,
        image: input.image);

    return const EditPostOutput();
  }
}

@freezed
class EditPostInput extends BaseInput with _$EditPostInput {
  const factory EditPostInput({
    required String id,
    required String content,
    required String location,
    required int privacySetting,
    Object? image,
  }) = _EditPostInput;
}

@freezed
class EditPostOutput extends BaseOutput with _$EditPostOutput {
  const EditPostOutput._();

  const factory EditPostOutput() = _EditPostOutput;
}
