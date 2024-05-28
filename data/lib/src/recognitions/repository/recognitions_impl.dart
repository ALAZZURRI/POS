import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/remote/recognitions_remote_data_source.dart';

@LazySingleton(as: RecognitionsRepository)
class RecognitionsRepositoryImpl implements RecognitionsRepository {
  RecognitionsRepositoryImpl(this._recognitionsRemoteDataSource);

  final RecognitionsRemoteDataSource _recognitionsRemoteDataSource;

  @override
  FutureOr<Object?> addRecognition(
      {required String userId,
      required String message,
      required String recognitionTypeId,
      String? amount}) async {
    await _recognitionsRemoteDataSource.addRecognition(
        userId: userId,
        message: message,
        recognitionTypeId: recognitionTypeId,
        amount: amount);
    return null;
  }

  @override
  Future<PagedList<RecognitionEntity>> getMyRecognitionsList(
      {required int page, required int? limit, String? userId}) async {
    final response = await _recognitionsRemoteDataSource.getMyRecognitionsList(
        page: page, limit: limit, userId: userId);
    return response;
  }

  @override
  Future<List<RecognitionTypeEntity>> getRecognitionTypesList() async {
    final response =
        await _recognitionsRemoteDataSource.getRecognitionTypesList();
    return response;
  }
}
