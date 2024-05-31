import '../base/app_exception.dart';

class ValidationException extends AppException {
  const ValidationException(this.kind) : super(AppExceptionType.validation);

  final ValidationExceptionKind kind;

  @override
  String toString() {
    return 'ValidationException: {kind: $kind}';
  }
}

enum ValidationExceptionKind {
  invalidEmail,
  emptyEmail,
  emptyPassword,
  emptyCommentContent,
  invalidPassword,
  invalidUserName,
  invalidPhoneNumber,
  invalidDateTime,
  passwordsAreNotMatch,

  emptyTitleCommunity,
  emptyAboutCommunity,
  emptyLogoImageCommunity,
  emptyCoverImageCommunity,
}
