import 'package:app/ui/Invoices/invoices_list/bloc/invoices.dart';
import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../widgets/item_invoice_view.dart';

@RoutePage<bool>()
class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<StatefulWidget> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState
    extends BasePageState<InvoicesScreen, InvoicesListBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const InvoicesListPageInitiated());
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<InvoicesListBloc, InvoicesListState>(
          listenWhen: (previous, current) =>
              previous.invoices != current.invoices,
          listener: (context, state) {},
        ),
        BlocListener<InvoicesListBloc, InvoicesListState>(
          listenWhen: (previous, current) =>
              previous.loadInvoicessException != current.loadInvoicessException,
          listener: (context, state) {
            if (state.loadInvoicessException != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("حدث خطأ: ${state.loadInvoicessException}"),
                ),
              );
            }
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
         await navigator.push(const AppRouteInfo.createInvoice());
    
        },
        backgroundColor: AppColors.defaultAppColor.primaryColor,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add),
      ),
      appBar: CommonAppBar(
        leadingIcon: LeadingIcon.none,
        text: S.current.invoices_title,
        titleType: AppBarTitle.text,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
            bloc.add(const InvoicesListPageInitiated());
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              
            },
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<InvoicesListBloc, InvoicesListState>(
          buildWhen: (previous, current) =>
              previous.invoices != current.invoices ||
              previous.isShimmerLoading != current.isShimmerLoading,
          builder: (context, state) {
            if (state.isShimmerLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.invoices.isEmpty) {
              return  Center(child: Text(S.current.invoices_empty_label));
            }

            return ListView.builder(
              itemCount: state.invoices.length,
              itemBuilder: (context, index) {
                final invoice = state.invoices[index];
                return ItemInvoiceView(
                  invoiceEntity: invoice,
                  onTap: () {
                    navigator
                        .push(AppRouteInfo.invoiceDetails(invoice.id ?? ""));
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
