import 'dart:async';

import '../../../domain.dart';

abstract class RecognitionsRepository {
  Future<PagedList<RecognitionEntity>> getMyRecognitionsList({
    required int page,
    required int? limit,
    String? userId,
  });

  Future<List<RecognitionTypeEntity>> getRecognitionTypesList();

  FutureOr<Object?> addRecognition(
      {required String userId,
      required String message,
      required String recognitionTypeId,
      String? amount});
}
