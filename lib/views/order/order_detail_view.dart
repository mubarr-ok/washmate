import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../models/order_model.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../../widgets/widgets/status_badge.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderModel order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          'ORDER DETAIL',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.darkGray1,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEEEEEE)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ── Order Info Card ───────────────────────────────────────────
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Order ID #${order.orderId.length > 6 ? order.orderId.substring(0, 6).toUpperCase() : order.orderId}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AppColors.darkGray1,
                        ),
                      ),
                      StatusBadge(
                        text: _statusText(order.status),
                        color: _statusColor(order.status),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _infoRow('Pick Up', _formatDate(order.createdAt)),
                  _infoRow('Address', order.pickupAddress),
                  if (order.status == 'confirmed' ||
                      order.status == 'onProcess' ||
                      order.status == 'done') ...[
                    const Divider(height: 24),
                    // ── Kurir Info ────────────────────────────────────────
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.lightBlue,
                          child: Icon(Icons.person, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'John Do',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.darkGray1,
                                ),
                              ),
                              Text(
                                '082 999 888',
                                style: TextStyle(color: AppColors.gray, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(context, '/home');
                          },
                          icon: const Icon(Icons.chat_bubble_outline, size: 16),
                          label: const Text('Chat'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(color: AppColors.primary),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Price Summary Card ────────────────────────────────────────
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Summary',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkGray1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _priceRow('Sub Total', order.subtotal),
                  _priceRow('Service Fee', order.serviceFee),
                  const Divider(height: 20),
                  _priceRow('Total', order.total, isBold: true, isTotal: true),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Action Buttons ────────────────────────────────────────────
            ..._buildActionButtons(context),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActionButtons(BuildContext context) {
    if (order.status == 'requested') {
      return [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => _showCancelDialog(context),
            child: const Text(
              'Cancel Order',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ];
    }

    if (order.status == 'calculated') {
      return [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/payment', arguments: order);
            },
            child: const Text(
              'Confirm & Pay',
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ];
    }

    return [];
  }

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Cancel Order',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: const Text('Are you sure you want to cancel the order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No', style: TextStyle(color: AppColors.gray)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            onPressed: () async {
              Navigator.pop(context); // tutup dialog
              final cancelled = order.toJson();
              cancelled['status'] = 'cancelled';
              await context
                  .read<OrderViewModel>()
                  .updateOrder(OrderModel.fromJson(cancelled));
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Yes',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.gray, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: AppColors.darkGray2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, double amount,
      {bool isBold = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 15 : 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.normal,
              color: isTotal ? AppColors.darkGray1 : AppColors.gray,
            ),
          ),
          Text(
            'IDR ${amount.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: isTotal ? 15 : 13,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
              color: isTotal ? AppColors.primary : AppColors.darkGray2,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return '-';
    final dt = timestamp.toDate();
    return '${dt.day.toString().padLeft(2, '0')}-'
        '${dt.month.toString().padLeft(2, '0')}-'
        '${dt.year}  '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  String _statusText(String status) {
    const map = {
      'requested': 'Requested',
      'pickedUp': 'Picked Up',
      'calculated': 'Calculated',
      'confirmed': 'Confirmed',
      'onProcess': 'On Process',
      'done': 'Done',
      'cancelled': 'Cancelled',
    };
    return map[status] ?? status;
  }

  Color _statusColor(String status) {
    const map = {
      'requested': Colors.orange,
      'pickedUp': Colors.blue,
      'calculated': Colors.purple,
      'confirmed': Colors.green,
      'onProcess': Colors.teal,
      'done': Colors.green,
      'cancelled': Colors.red,
    };
    return map[status] ?? Colors.grey;
  }
}