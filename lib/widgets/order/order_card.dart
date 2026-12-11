import 'package:flutter/material.dart';

import '../../models/order_model.dart';
import '../widgets/status_badge.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;

  const OrderCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/order-detail',
          arguments: order,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          children: [
            infoRow(
              "Order ID:",
              "#${order.orderId}",
            ),

            infoRow(
              "Order Date:",
              order.createdAt == null
                ? "-"
                : order.createdAt!
                    .toDate()
                    .toString()
                    .substring(0,10),
            ),

            infoRow(
              "Pick Up:",
              order.pickupAddress,
            ),

            infoRow(
              "Total Amount:",
              "IDR ${order.total.toStringAsFixed(0)}",
            ),

            const Divider(),

            Align(
              alignment: Alignment.centerLeft,
              child: StatusBadge(
                text: order.status,
                color: getStatusColor(order.status),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getStatusText(String status) {
    switch (status) {
      case 'requested':
        return "Requested";

      case 'pickedUp':
        return "Picked Up";

      case 'calculated':
        return "Calculated";

      case 'confirmed':
        return "Confirmed";

      case 'onProcess':
        return "On Process";

      case 'done':
        return "Done";

      case 'cancelled':
        return "Cancelled";

      default:
        return status;
    }
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'requested':
        return Colors.orange;

      case 'pickedUp':
        return Colors.blue;

      case 'calculated':
        return Colors.purple;

      case 'confirmed':
        return Colors.green;

      case 'onProcess':
        return Colors.teal;

      case 'done':
        return Colors.green;

      case 'cancelled':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  Widget infoRow(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(title),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}