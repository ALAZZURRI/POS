import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../common_view/text_input.dart';
import '../edit_invoices/bloc/edit_invoice.dart';

class EditInvoiceForm extends StatefulWidget {
  final InvoiceEntity? invoice;
  final String? invoiceId;

  const EditInvoiceForm({super.key, this.invoice, this.invoiceId});

  @override
  State<EditInvoiceForm> createState() => _EditInvoiceFormState();
}

class _EditInvoiceFormState
    extends BasePageState<EditInvoiceForm, EditInvoiceBloc> {
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController customerPhoneController = TextEditingController();
  final TextEditingController customerEmailController = TextEditingController();
  final TextEditingController invoiceNumberController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _initializeFields();
  }

  void _initializeFields() {
    if (widget.invoice != null) {
      final invoice = widget.invoice!;
      customerNameController.text = invoice.customerName ?? '';
      customerPhoneController.text = invoice.customerPhone ?? '';
      customerEmailController.text = invoice.customerEmail ?? '';
      invoiceNumberController.text = invoice.invoiceNumber ?? '';
      amountController.text = invoice.amount?.toString() ?? '';

    }
  }

  @override
  Widget buildPage(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.d8.responsive(),
        vertical: Dimens.d16.responsive(),
      ),
      child: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              customerNameController,
              S.current.customer_name_label,
              S.current.customer_name_hint,
              onChanged: (val) =>
                  bloc.add(EditCustomerNameChanged(customerName: val)),
            ),
            _buildTextField(
              customerPhoneController,
              S.current.customer_phone_label,
              S.current.customer_phone_hint,
              keyboardType: TextInputType.phone,
              onChanged: (val) =>
                  bloc.add(EditCustomerPhoneChanged(customerPhone: val)),
            ),
            _buildTextField(
              customerEmailController,
              S.current.customer_email_label,
              S.current.customer_email_hint,
              keyboardType: TextInputType.emailAddress,
              onChanged: (val) =>
                  bloc.add(EditCustomerEmailChanged(customerEmail: val)),
            ),
            _buildTextField(
              invoiceNumberController,
              "رقم الفاتورة",
              "أدخل رقم الفاتورة",
              onChanged: (val) =>
                  bloc.add(EditInvoiceNumberChanged(invoiceNumber: val)),
            ),
            _buildTextField(
              amountController,
              S.current.amount_label,
              S.current.amount_hint,
              keyboardType: TextInputType.number,
              onChanged: (val) => bloc.add(EditAmountChanged(amount: val)),
            ),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
            Text(S.current.invoice_items_label,
                style: AppTextStyles.s14w400Primary()),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            BlocBuilder<EditInvoiceBloc, EditInvoiceState>(
              builder: (context, state) {
                final invoiceItems = state.invoiceItems ?? [];
                return _buildProductsList(invoiceItems);
              },
            ),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d24.responsive()),
            _buildSaveInvoiceButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, String hint,
      {TextInputType keyboardType = TextInputType.text,
      ValueChanged<String>? onChanged}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
      child: MyTextFormField(
        lable: label,
        hintText: hint,
        controller: controller,
        keyboardType: keyboardType,
        maxLines: 1,
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.isEmpty) return S.current.requiredField;
          if (keyboardType == TextInputType.number &&
              double.tryParse(value) == null) return "أدخل رقم صالح";
          return null;
        },
      ),
    );
  }

  Widget _buildProductsList(List<InvoiceItemEntity> products) {
    return Column(
      children: [
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: products.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) {
            final product = products[index];
            return ListTile(
              title: Text(product.name),
              subtitle: Text(
                  '${S.current.invoice_items_name_item}: ${product.price} | ${S.current.invoice_items_price_item}: ${product.quantity} | ${S.current.invoice_items_quantity_item}: ${product.price * product.quantity}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () =>
                        _showProductDialog(editIndex: index, product: product),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      bloc.add(InvoiceItemRemoved(index: index));
                    },
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () => _showProductDialog(),
          icon: const Icon(Icons.add),
          label: Text(S.current.invoice_items_add_item),
        ),
      ],
    );
  }

  void _showProductDialog({int? editIndex, InvoiceItemEntity? product}) {
    final isEditing = editIndex != null && product != null;

    final nameController = TextEditingController(text: product?.name ?? "");
    final priceController =
        TextEditingController(text: product?.price.toString() ?? "");
    final quantityController =
        TextEditingController(text: product?.quantity.toString() ?? "1");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEditing
            ? S.current.invoice_items_edit_item
            : S.current.invoice_items_add_item),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration:
                  InputDecoration(labelText: S.current.invoice_items_name_item),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                  labelText: S.current.invoice_items_price_item),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: quantityController,
              decoration: InputDecoration(
                  labelText: S.current.invoice_items_quantity_item),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(S.current.cancel_label)),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final price = double.tryParse(priceController.text.trim()) ?? 0;
              final quantity =
                  int.tryParse(quantityController.text.trim()) ?? 1;
              if (name.isEmpty || price <= 0) return;

              final newInvoiceItem = InvoiceItemEntity(
                name: name,
                price: price,
                quantity: quantity,
              );

              if (isEditing) {
                bloc.add(InvoiceItemUpdated(
                    index: editIndex!, invoiceItem: newInvoiceItem));
              } else {
                bloc.add(InvoiceItemAdded(invoiceItem: newInvoiceItem));
              }

              Navigator.pop(context);
            },
            child: Text(isEditing
                ? S.current.invoice_items_edit_item
                : S.current.invoice_items_add_item),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveInvoiceButton(BuildContext context) => FilledButton(
        style: ElevatedButton.styleFrom(
            minimumSize: Size.fromHeight(Dimens.d42.responsive())),
        onPressed: () {
          if (globalKey.currentState!.validate()) {
            if (widget.invoiceId != null) {
              bloc.add(EditInvoiceButtonPressed(invoiceId: widget.invoiceId!));
            }
          }
        },
        child: Text(S.current.edit_invoice_button_label),
      );
}
