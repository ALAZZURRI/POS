import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../widgets/create_invoice_body_view.dart';
import '../bloc/create_invoice.dart';

@RoutePage()
class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreateInvoiceScreenState();
  }
}

class _CreateInvoiceScreenState
    extends BasePageState<CreateInvoiceScreen, CreateInvoiceBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
          text: S.current.create_invoice_title,
          titleType: AppBarTitle.text,
    ),
      body: const CreateInvoiceBodyView(),
    );
  }
}

