import 'package:app/common_view/common_app_bar.dart';
import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../widgets/edit_invoice_body_view.dart';
import '../bloc/edit_invoice.dart';

@RoutePage()
class EditInvoiceScreen extends StatefulWidget {
  const EditInvoiceScreen({required this.invoiceId, super.key});

  final String invoiceId;

  @override
  State<StatefulWidget> createState() {
    return _EditInvoiceScreenState();
  }

}

class _EditInvoiceScreenState
    extends BasePageState<EditInvoiceScreen, EditInvoiceBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(EditInvoicePageInitiated(invoiceId: widget.invoiceId));
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EditInvoiceBloc, EditInvoiceState>(
          listenWhen: (previous, current) =>
              previous.exception != current.exception,
          listener: (context, state) {
             {}
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        text: S.current.details_invoice_label,
        titleType: AppBarTitle.text,
        leadingIcon: LeadingIcon.back,

      ),
      body: SafeArea(
        child: BlocBuilder<EditInvoiceBloc, EditInvoiceState>(
          buildWhen: (previous, current) =>
              previous.isShimmerLoading != current.isShimmerLoading ||
              previous.customerName != current.customerName,
          builder: (context, state) {
            if (state.isShimmerLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.customerName == null) {
              return Center(child: Text(S.current.invoices_empty_label));
            }

            return EditInvoiceBodyView(invoice: state.invoiceEntity,invoiceId:widget.invoiceId);
          },
        ),
      ),
    );
  }
}
