import 'package:app/common_view/common_app_bar.dart';
import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../widgets/invoice_details_body_view.dart';
import '../bloc/invoice_details.dart';

@RoutePage()
class InvoiceDetailsScreen extends StatefulWidget {
  const InvoiceDetailsScreen({required this.invoiceId, super.key});

  final String invoiceId;

  @override
  State<StatefulWidget> createState() {
    return _InvoiceDetailsScreenState();
  }
}

class _InvoiceDetailsScreenState
    extends BasePageState<InvoiceDetailsScreen, InvoiceDetailsBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(InvoiceDetailsPageInitiated(invoiceId: widget.invoiceId));
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<InvoiceDetailsBloc, InvoiceDetailsState>(
          listenWhen: (previous, current) =>
              previous.exception != current.exception,
          listener: (context, state) {
            if (state.exception != null) {}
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
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await navigator.push(AppRouteInfo.editInvoice(widget.invoiceId));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: ()  async{
              await navigator.showDialog(AppPopupInfo.confirmDialog(
                title:S.current.delete_invoice_confirm_title,
                message: S.current.delete_invoice_confirm_desc,
                confirmButtonText: S.current.delete_label,
                onPositiveButtonPressed: () async{
                  bloc.add(InvoiceDeleted(invoiceId: widget.invoiceId));

                },
                onNeutralButtonPressed: () async{
                await navigator.pop(result: true, useRootNavigator: true);
                }
              ));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<InvoiceDetailsBloc, InvoiceDetailsState>(
          buildWhen: (previous, current) =>
              previous.isShimmerLoading != current.isShimmerLoading ||
              previous.invoiceEntity != current.invoiceEntity,
          builder: (context, state) {
            if (state.isShimmerLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.invoiceEntity == null) {
              return Center(child: Text(S.current.invoices_empty_label));
            }

            return InvoiceDetailsBodyView(invoicesEntity: state.invoiceEntity!);
          },
        ),
      ),
    );
  }
}
