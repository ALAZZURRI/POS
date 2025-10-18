import 'package:flutter/material.dart';
import 'package:domain/domain.dart';
import 'package:intl/intl.dart';

class ItemInvoiceView extends StatelessWidget {
  final InvoiceEntity invoiceEntity;
  final VoidCallback? onTap;

  const ItemInvoiceView({
    required this.invoiceEntity,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = invoiceEntity.createdAt != null
        ? DateFormat('yyyy-MM-dd').format(invoiceEntity.createdAt!)
        : "—";
    final itemsCount = invoiceEntity.items.length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.withOpacity(0.3), // حدود رمادية خفيفة
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left side: User name & date
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    invoiceEntity.customerName ?? "فاتورة",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              // Right side: Amount & items count
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.greenAccent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "${invoiceEntity.amount?.toStringAsFixed(2) ?? "0.00"} \$",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "$itemsCount item${itemsCount > 1 ? 's' : ''}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
