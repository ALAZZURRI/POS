import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'invoices.dart';

@Injectable()
class InvoicesListBloc extends BaseBloc<InvoicesListEvent, InvoicesListState> {
  InvoicesListBloc(this._getInvoicesListUseCase) : super(InvoicesListState()) {
    on<InvoicesListPageInitiated>(
      _onInvoicesListPageInitiated,
      transformer: log(),
    );

    // on<InvoicesListPageRefreshed>(
    //   _onInvoicesListPageRefreshed,
    //   transformer: log(),
    // );
  }
  final GetInvoicesListUseCase _getInvoicesListUseCase;

  FutureOr<void> _onInvoicesListPageInitiated(
      InvoicesListPageInitiated event, Emitter<InvoicesListState> emit) async {
    await _getInvoicess(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  // FutureOr<void> _onInvoicesListPageRefreshed(
  //     InvoicesListPageRefreshed event, Emitter<InvoicesListState> emit) async {
  //   await _getInvoicess(
  //     emit: emit,
  //     isInitialLoad: true,
  //     doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
  //     doOnSuccessOrError: () async {
  //       emit(state.copyWith(isShimmerLoading: false));

  //       if (!event.completer.isCompleted) {
  //         event.completer.complete();
  //       }
  //     },
  //   );
  // }

  Future<void> _getInvoicess({
  required Emitter<InvoicesListState> emit,
  required bool isInitialLoad,
  Future<void> Function()? doOnSubscribe,
  Future<void> Function()? doOnSuccessOrError,
}) async {
  return runBlocCatching(
    action: () async {
      // إعادة تعيين الأخطاء والتحميل
      emit(state.copyWith(
        loadInvoicessException: null,
        isShimmerLoading: true,
      ));

      // الاستدعاء الفعلي للاستخدام
      try {
        await for (final output in _getInvoicesListUseCase.execute(
            const GetInvoicesListInput())) {
          print("List =============== ${output.invoices}");

          emit(state.copyWith(
            invoices: output.invoices ?? [],
            isShimmerLoading: false,
          ));
        }
      } catch (e) {
        // التعامل مع الخطأ ضمن البلوك
        print("Error =============== $e");
    
      }

      emit(state.copyWith(isShimmerLoading: false));
    },
    doOnError: (e) async {
      emit(state.copyWith(loadInvoicessException: e));
    },
    doOnSubscribe: doOnSubscribe,
    doOnSuccessOrError: doOnSuccessOrError,
    handleLoading: false,
    maxRetries: 3,
  );
}

}
