import 'dart:async';
import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'create_invoice.dart';

@Injectable()
@LazySingleton()
class CreateInvoiceBloc extends BaseBloc<CreateInvoiceEvent, CreateInvoiceState> {
  CreateInvoiceBloc(this._createInvoiceUseCase)
      : super(const CreateInvoiceState()) {
    on<CustomerNameChanged>(_onCustomerNameChanged, transformer: distinct());
    on<CustomerPhoneChanged>(_onCustomerPhoneChanged, transformer: distinct());
    on<CustomerEmailChanged>(_onCustomerEmailChanged, transformer: distinct());
    on<InvoiceNumberChanged>(_onInvoiceNumberChanged, transformer: distinct());
    on<AmountChanged>(_onAmountChanged, transformer: distinct());

    on<InvoiceItemAdded>(_onInvoiceItemAdded);
    on<InvoiceItemUpdated>(_onInvoiceItemUpdated);
    on<InvoiceItemRemoved>(_onInvoiceItemRemoved);

    on<CreateInvoiceButtonPressed>(_onCreateInvoiceButtonPressed, transformer: log());
  }

  final CreateInvoiceUseCase _createInvoiceUseCase;

 
  void _onCustomerNameChanged(
      CustomerNameChanged event, Emitter<CreateInvoiceState> emit) {
    emit(state.copyWith(customerName: event.customerName));
  }

  void _onCustomerPhoneChanged(
      CustomerPhoneChanged event, Emitter<CreateInvoiceState> emit) {
    emit(state.copyWith(customerPhone: event.customerPhone));
  }

  void _onCustomerEmailChanged(
      CustomerEmailChanged event, Emitter<CreateInvoiceState> emit) {
    emit(state.copyWith(customerEmail: event.customerEmail));
  }

  void _onInvoiceNumberChanged(
      InvoiceNumberChanged event, Emitter<CreateInvoiceState> emit) {
    emit(state.copyWith(invoiceNumber: event.invoiceNumber));
  }

  void _onAmountChanged(
      AmountChanged event, Emitter<CreateInvoiceState> emit) {
    emit(state.copyWith(amount: event.amount));
  }

 
  void _onInvoiceItemAdded(InvoiceItemAdded event, Emitter<CreateInvoiceState> emit) {
    final updatedInvoiceItems = List<InvoiceItemEntity>.from(state.invoiceItems)
      ..add(event.InvoiceItem);
    emit(state.copyWith(invoiceItems: updatedInvoiceItems));
  }

  void _onInvoiceItemUpdated(InvoiceItemUpdated event, Emitter<CreateInvoiceState> emit) {
    final updatedInvoiceItems = List<InvoiceItemEntity>.from(state.invoiceItems);
    if (event.index >= 0 && event.index < updatedInvoiceItems.length) {
      updatedInvoiceItems[event.index] = event.InvoiceItem;
      emit(state.copyWith(invoiceItems: updatedInvoiceItems));
    }
  }

  void _onInvoiceItemRemoved(InvoiceItemRemoved event, Emitter<CreateInvoiceState> emit) {
    final updatedInvoiceItems = List<InvoiceItemEntity>.from(state.invoiceItems);
    if (event.index >= 0 && event.index < updatedInvoiceItems.length) {
      updatedInvoiceItems.removeAt(event.index);
      emit(state.copyWith(invoiceItems: updatedInvoiceItems));
    }
  }

  FutureOr<void> _onCreateInvoiceButtonPressed(
      CreateInvoiceButtonPressed event, Emitter<CreateInvoiceState> emit) async {
    return runBlocCatching(
      action: () async {
        await _createInvoiceUseCase.execute(CreateInvoiceInput(
          customerName: state.customerName,
          customerPhone: state.customerPhone,
          customerEmail: state.customerEmail,
          invoiceNumber: state.invoiceNumber,
          amount: double.tryParse(state.amount ?? '0') ?? 0,
          items: state.invoiceItems, 
        ), false);

        await showSuccessDialog(
          S.current.create_invoice_sucess_title,
          S.current.create_invoice_sucess_desc,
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
        // emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
