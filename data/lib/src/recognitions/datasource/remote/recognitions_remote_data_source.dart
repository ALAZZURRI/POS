import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/recognition_data_mapper.dart';
import '../../../repository/source/api/mapper/recognition_type_data_mapper.dart';

@LazySingleton(as: RecognitionsRemoteDataSource)
class RecognitionsRemoteDataSourceImpl implements RecognitionsRemoteDataSource {
  RecognitionsRemoteDataSourceImpl(this._appApiService,
      this._recognitionDataMapper, this._recognitionTypeDataMapper);

  final AppApiService _appApiService;

  final RecognitionDataMapper _recognitionDataMapper;
  final RecognitionTypeDataMapper _recognitionTypeDataMapper;

  @override
  Future<PagedList<RecognitionEntity>> getMyRecognitionsList(
      {required int page, required int? limit, String? userId}) async {
    final response = await _appApiService.getMyRecognitionsList(
        pageNumber: page,
        pageSize: limit,
        userId: '19fe562c-ca7e-4fb5-b7c2-ddc3521e385f');
    return PagedList(
        data: _recognitionDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<List<RecognitionTypeEntity>> getRecognitionTypesList() async {
    final response = await _appApiService.getRecognitionTypesList();
    return _recognitionTypeDataMapper.mapToListEntity(response?.data);
  }

  @override
  FutureOr<Object?> addRecognition(
      {required String userId,
      required String message,
      required String recognitionTypeId,
      String? amount}) async {
    final result = await _appApiService.addRecognition(
        userId: userId,
        message: message,
        recognitionTypeId: recognitionTypeId,
        amount: amount);
    return result?.data;
  }
}

abstract class RecognitionsRemoteDataSource {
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
