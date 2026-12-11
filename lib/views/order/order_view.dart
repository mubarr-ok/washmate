import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../models/order_model.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../../widgets/order/order_card.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    // FIX: panggil loadOrders di initState agar data termuat
    Future.microtask(() {
      context.read<OrderViewModel>().loadOrders();
    });
  }

  List<OrderModel> _filteredOrders(List<OrderModel> orders) {
    switch (_selectedTab) {
      case 0:
        return orders
            .where((o) => o.status != 'done' && o.status != 'cancelled')
            .toList();
      case 1:
        return orders.where((o) => o.status == 'done').toList();
      case 2:
        return orders.where((o) => o.status == 'cancelled').toList();
      default:
        return orders;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          'ORDER HISTORY',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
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
      body: Consumer<OrderViewModel>(
        builder: (context, vm, _) {
          final filtered = _filteredOrders(vm.orders);

          return Column(
            children: [
              // ── Tab Bar ──────────────────────────────────────────────────
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
                  children: [
                    _tabButton(0, 'Upcoming', vm.orders),
                    const SizedBox(width: 8),
                    _tabButton(1, 'Completed', vm.orders),
                    const SizedBox(width: 8),
                    _tabButton(2, 'Cancelled', vm.orders),
                  ],
                ),
              ),

              const SizedBox(height: 4),

              // ── Body ─────────────────────────────────────────────────────
              Expanded(
                child: vm.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : filtered.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                            itemCount: filtered.length,
                            itemBuilder: (_, index) {
                              return OrderCard(order: filtered[index]);
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _tabButton(int index, String title, List<OrderModel> allOrders) {
    final isSelected = _selectedTab == index;

    // Hitung badge count per tab
    int count = 0;
    if (index == 0) {
      count = allOrders
          .where((o) => o.status != 'done' && o.status != 'cancelled')
          .length;
    } else if (index == 1) {
      count = allOrders.where((o) => o.status == 'done').length;
    } else {
      count = allOrders.where((o) => o.status == 'cancelled').length;
    }

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 42,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.lightBlue : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? AppColors.primary : const Color(0xFFE0E0E0),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.gray,
                ),
              ),
              if (count > 0) ...[
                const SizedBox(width: 4),
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.gray,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_laundry_service_outlined,
            size: 72,
            color: AppColors.gray.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          const Text(
            'There is no order',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/pickup');
            },
            child: const Text(
              'SET PICK UP NOW',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}