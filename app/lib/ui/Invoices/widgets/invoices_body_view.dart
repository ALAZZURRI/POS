
import 'package:flutter/material.dart';

import '../invoices_list/bloc/invoices.dart';

class InvoicesBodyView extends StatelessWidget {
  final InvoicesListState state;
  final InvoicesListBloc bloc;

  const InvoicesBodyView({
    required this.state,
    required this.bloc,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text("InvoicesBodyView ${state.invoices.isEmpty}");
  }
}
