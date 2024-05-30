import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'create_community_use_case.freezed.dart';

@Injectable()
class CreateCommunityUseCase
    extends BaseFutureUseCase<CreateCommunityInput, CreateCommunityOutput> {
  const CreateCommunityUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<CreateCommunityOutput> buildUseCase(CreateCommunityInput input) async {
    await _repository.createCommunity(
        title: input.title,
        about: input.about,
        coverImage: input.coverImage);

    return const CreateCommunityOutput();
  }
}

@freezed
class CreateCommunityInput extends BaseInput with _$CreateCommunityInput {
  const factory CreateCommunityInput({
    required String title,
    required String about,
    required File coverImage,
  }) = _CreateCommunityInput;
}

@freezed
class CreateCommunityOutput extends BaseOutput with _$CreateCommunityOutput {
  const CreateCommunityOutput._();

  const factory CreateCommunityOutput() = _CreateCommunityOutput;
}
