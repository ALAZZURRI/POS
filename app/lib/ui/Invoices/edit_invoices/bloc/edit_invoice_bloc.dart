import 'dart:async';
import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'edit_invoice.dart';

@Injectable()
class EditInvoiceBloc extends BaseBloc<EditInvoiceEvent, EditInvoiceState> {
  EditInvoiceBloc(
    this._editInvoiceUseCase,
    this._getInvoiceByIdUseCase,
  ) : super(const EditInvoiceState()) {
    on<EditInvoicePageInitiated>(_onEditInvoicePageInitiated, transformer: log());

    on<EditCustomerNameChanged>(_onCustomerNameChanged, transformer: distinct());
    on<EditCustomerPhoneChanged>(_onCustomerPhoneChanged, transformer: distinct());
    on<EditCustomerEmailChanged>(_onCustomerEmailChanged, transformer: distinct());
    on<EditInvoiceNumberChanged>(_onInvoiceNumberChanged, transformer: distinct());
    on<EditAmountChanged>(_onAmountChanged, transformer: distinct());

    on<InvoiceItemAdded>(_onInvoiceItemAdded);
    on<InvoiceItemUpdated>(_onInvoiceItemUpdated);
    on<InvoiceItemRemoved>(_onInvoiceItemRemoved);

    on<EditInvoiceButtonPressed>(_onEditInvoiceButtonPressed, transformer: log());
  }

  final EditInvoiceUseCase _editInvoiceUseCase;
  final GetInvoiceByIdUseCase _getInvoiceByIdUseCase;

  FutureOr<void> _onEditInvoicePageInitiated(
    EditInvoicePageInitiated event,
    Emitter<EditInvoiceState> emit,
  ) async {
    return runBlocCatching(
      action: () async {
        final result = await _getInvoiceByIdUseCase.execute(
          GetInvoiceByIdInput(invoiceId: event.invoiceId),
          true,
        );

        final invoice = result.Invoices ?? const InvoiceEntity();

        emit(state.copyWith(
          customerName: invoice.customerName ?? '',
          customerPhone: invoice.customerPhone ?? '',
          customerEmail: invoice.customerEmail ?? '',
          invoiceNumber: invoice.invoiceNumber ?? '',
          amount: invoice.amount?.toString() ?? '',
          invoiceEntity: invoice,
          invoiceItems: invoice.items ?? [],
        ));
      },
      handleError: true,
    );
  }

  void _onCustomerNameChanged(
      EditCustomerNameChanged event, Emitter<EditInvoiceState> emit) {
    emit(state.copyWith(customerName: event.customerName));
  }

  void _onCustomerPhoneChanged(
      EditCustomerPhoneChanged event, Emitter<EditInvoiceState> emit) {
    emit(state.copyWith(customerPhone: event.customerPhone));
  }

  void _onCustomerEmailChanged(
      EditCustomerEmailChanged event, Emitter<EditInvoiceState> emit) {
    emit(state.copyWith(customerEmail: event.customerEmail));
  }

  void _onInvoiceNumberChanged(
      EditInvoiceNumberChanged event, Emitter<EditInvoiceState> emit) {
    emit(state.copyWith(invoiceNumber: event.invoiceNumber));
  }

  void _onAmountChanged(
      EditAmountChanged event, Emitter<EditInvoiceState> emit) {
    emit(state.copyWith(amount: event.amount));
  }

  void _onInvoiceItemAdded(
      InvoiceItemAdded event, Emitter<EditInvoiceState> emit) {
    final updatedItems = List<InvoiceItemEntity>.from(state.invoiceItems)
      ..add(event.invoiceItem);
    emit(state.copyWith(invoiceItems: updatedItems));
  }

  void _onInvoiceItemUpdated(
      InvoiceItemUpdated event, Emitter<EditInvoiceState> emit) {
    final updatedItems = List<InvoiceItemEntity>.from(state.invoiceItems);
    if (event.index >= 0 && event.index < updatedItems.length) {
      updatedItems[event.index] = event.invoiceItem;
      emit(state.copyWith(invoiceItems: updatedItems));
    }
  }

  void _onInvoiceItemRemoved(
      InvoiceItemRemoved event, Emitter<EditInvoiceState> emit) {
    final updatedItems = List<InvoiceItemEntity>.from(state.invoiceItems);
    if (event.index >= 0 && event.index < updatedItems.length) {
      updatedItems.removeAt(event.index);
      emit(state.copyWith(invoiceItems: updatedItems));
    }
  }

  FutureOr<void> _onEditInvoiceButtonPressed(
      EditInvoiceButtonPressed event, Emitter<EditInvoiceState> emit) async {
    return runBlocCatching(
      action: () async {
        await _editInvoiceUseCase.execute(
          EditInvoiceInput(
            invoiceId: event.invoiceId,
            customerName: state.customerName,
            customerPhone: state.customerPhone,
            customerEmail: state.customerEmail,
            invoiceNumber: state.invoiceNumber,
            amount: double.tryParse(state.amount) ?? 0,
            items: state.invoiceItems,
          ),
          false,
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
    );
  }
}
