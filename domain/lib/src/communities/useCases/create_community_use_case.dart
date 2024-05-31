import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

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
    if (!ValidationUtils.isEmpty(input.title)) {
      throw const ValidationException(
          ValidationExceptionKind.emptyTitleCommunity);
    }

    if (!ValidationUtils.isEmpty(input.about)) {
      throw const ValidationException(
          ValidationExceptionKind.emptyAboutCommunity);
    }

    if (!ValidationUtils.isNotNull(input.logoImage)) {
      throw const ValidationException(
          ValidationExceptionKind.emptyLogoImageCommunity);
    }

    if (!ValidationUtils.isNotNull(input.coverImage)) {
      throw const ValidationException(
          ValidationExceptionKind.emptyCoverImageCommunity);
    }

    await _repository.createCommunity(
        title: input.title,
        about: input.about,
        coverImage: input.coverImage!,
        logoImage: input.logoImage!);

    return const CreateCommunityOutput();
  }
}

@freezed
class CreateCommunityInput extends BaseInput with _$CreateCommunityInput {
  const factory CreateCommunityInput({
    required String title,
    required String about,
    required File? coverImage,
    required File? logoImage,
  }) = _CreateCommunityInput;
}

@freezed
class CreateCommunityOutput extends BaseOutput with _$CreateCommunityOutput {
  const CreateCommunityOutput._();

  const factory CreateCommunityOutput() = _CreateCommunityOutput;
}
