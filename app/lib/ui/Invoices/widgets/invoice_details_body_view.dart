import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';

class InvoiceDetailsBodyView extends StatelessWidget {
  const InvoiceDetailsBodyView({required this.invoicesEntity, super.key});

  final InvoiceEntity invoicesEntity;

  @override
  Widget build(BuildContext context) {
    final invoice = invoicesEntity;
    final currencyFormat = NumberFormat("#,##0.00", "en_US");

    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimens.d16.responsive()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Customer Information
          Text("Customer Info", style: AppTextStyles.s16w500Primary().copyWith(
            color: AppColors.defaultAppColor.primaryColor,
            fontWeight: FontWeight.bold
          )),
          SizedBox(height: Dimens.d8.responsive()),
          _buildOutlineCard(
            child: _buildCustomerInfoContent(invoice),
          ),

          SizedBox(height: Dimens.d16.responsive()),

          // Items Information
          Text("Items", style: AppTextStyles.s16w500Primary().copyWith(
                color: AppColors.defaultAppColor.primaryColor,
            fontWeight: FontWeight.bold
          )),
          SizedBox(height: Dimens.d8.responsive()),
          _buildOutlineCard(
            child: _buildItemsList(invoice.items),
          ),

          SizedBox(height: Dimens.d16.responsive()),

          // Total Amount
          _buildTotalAmountCard(context, invoice.amount),
        ],
      ),
    );
  }

  Widget _buildOutlineCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(Dimens.d12.responsive()),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(Dimens.d12.responsive()),
        border: Border.all(color: AppColors.defaultAppColor.primaryColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildCustomerInfoContent(InvoiceEntity invoice) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow(Icons.person, "Name", invoice.customerName),
        _infoRow(Icons.phone, "Phone", invoice.customerPhone ?? "—"),
        _infoRow(Icons.email, "Email", invoice.customerEmail ?? "—"),
      ],
    );
  }

  Widget _buildItemsList(List<InvoiceItemEntity> items) {
    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: Dimens.d16.responsive()),
          child: Text("No items added."),
        ),
      );
    }

    return Column(
      children: [
        _buildItemsHeader(),
        const Divider(height: 1),
        ...items.map((item) => _buildItemRow(item)).toList(),
      ],
    );
  }

  Widget _buildItemsHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: Dimens.d8.responsive(),
        horizontal: Dimens.d12.responsive(),
      ),
      child: Row(
        children: const [
          Expanded(flex: 4, child: Text("Name", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text("Qty", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text("Price", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text("Total", style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildItemRow(InvoiceItemEntity item) {
    final total = item.price * item.quantity;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: Dimens.d8.responsive(),
        horizontal: Dimens.d12.responsive(),
      ),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(item.name)),
          Expanded(flex: 2, child: Text(item.quantity.toString())),
          Expanded(flex: 3, child: Text(item.price.toStringAsFixed(2))),
          Expanded(flex: 3, child: Text(total.toStringAsFixed(2))),
        ],
      ),
    );
  }

  Widget _buildTotalAmountCard(BuildContext context, double total) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(Dimens.d16.responsive()),
      decoration: BoxDecoration(
        color: AppColors.defaultAppColor.primaryColor,
        borderRadius: BorderRadius.circular(Dimens.d12.responsive()),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Total Amount",
            style: AppTextStyles.s16w500Primary().copyWith(
              color: AppColors.white
            ),
          ),
          Text(
            "${total.toStringAsFixed(2)} ",
            style: AppTextStyles.s16w500Primary()
                .copyWith(color:AppColors.white
),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.d4.responsive()),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.defaultAppColor.primaryColor),
          SizedBox(width: Dimens.d8.responsive()),
          Text("$label: ", style: AppTextStyles.s14w400Primary()),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.s14w400Primary(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
