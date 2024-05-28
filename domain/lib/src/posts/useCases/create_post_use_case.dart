import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'create_post_use_case.freezed.dart';

@Injectable()
class CreatePostUseCase
    extends BaseFutureUseCase<CreatePostInput, CreatePostOutput> {
  const CreatePostUseCase(this._repository);

  final PostsRepository _repository;

  @protected
  @override
  Future<CreatePostOutput> buildUseCase(CreatePostInput input) async {
    await _repository.createPost(
        content: input.content,
        location: input.location,
        privacySetting: input.privacySetting,
        image: input.image);

    return const CreatePostOutput();
  }
}

@freezed
class CreatePostInput extends BaseInput with _$CreatePostInput {
  const factory CreatePostInput({
    required String content,
    required String location,
    required int privacySetting,
    Object? image,
  }) = _CreatePostInput;
}

@freezed
class CreatePostOutput extends BaseOutput with _$CreatePostOutput {
  const CreatePostOutput._();

  const factory CreatePostOutput() = _CreatePostOutput;
}
