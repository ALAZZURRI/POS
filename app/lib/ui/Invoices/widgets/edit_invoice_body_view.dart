import 'package:flutter/material.dart';
import 'package:domain/domain.dart';

import 'create_ invoice_form.dart';
import 'edit_ invoice_form.dart';

class EditInvoiceBodyView extends StatelessWidget {
  final InvoiceEntity invoice;
  final String invoiceId;

  const EditInvoiceBodyView({
    required this.invoice, required this.invoiceId, super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EditInvoiceForm(
      invoice: invoice,
      invoiceId: invoiceId,
    );
  }
}
