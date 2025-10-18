import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'invoice_details.dart';

@Injectable()
class InvoiceDetailsBloc
    extends BaseBloc<InvoiceDetailsEvent, InvoiceDetailsState> {
  InvoiceDetailsBloc(
    this._getInvoiceByIdUseCase,
    this._deleteInvoiceUseCase,
  ) : super(InvoiceDetailsState()) {
    on<InvoiceDetailsPageInitiated>(
      _onInvoiceDetailsPageInitiated,
      transformer: log(),
    );

    on<InvoiceDeleted>(
      _onInvoiceDeleted,
      transformer: log(),
    );
  }

  final GetInvoiceByIdUseCase _getInvoiceByIdUseCase;
  final DeleteInvoiceUseCase _deleteInvoiceUseCase;

  FutureOr<void> _onInvoiceDetailsPageInitiated(
    InvoiceDetailsPageInitiated event,
    Emitter<InvoiceDetailsState> emit,
  ) async {
    return runBlocCatching(
      action: () async {
        final item = await _getInvoiceByIdUseCase.execute(
          GetInvoiceByIdInput(invoiceId: event.invoiceId),
          true,
        );
        emit(state.copyWith(
          invoiceEntity: item.Invoices ?? const InvoiceEntity(),
        ));
      },
      handleError: true,
    );
  }

  FutureOr<void> _onInvoiceDeleted(
    InvoiceDeleted event,
    Emitter<InvoiceDetailsState> emit,
  ) async {
    return runBlocCatching(
      action: () async {
        await _deleteInvoiceUseCase.execute(
          DeleteInvoiceInput(invoiceId: event.invoiceId),
          true,
        );
       await showSuccessDialog(
          S.current.edit_invoice_success_title,
          S.current.edit_invoice_success_desc,
          () async {
            final res = await navigator.pop(result: true, useRootNavigator: true);
            if (res) {
              await navigator.pop(result: true, useRootNavigator: true);
            }
          },
          null,
        );
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(exception: e));
      },
    );
  }
}
