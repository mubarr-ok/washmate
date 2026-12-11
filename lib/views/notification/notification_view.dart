import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../models/notification_model.dart';
import '../../viewmodels/notification_viewmodel.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _selectedTab = 0; // 0=All, 1=Order, 2=Promotion

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<NotificationViewModel>().loadNotifications();
    });
  }

  List<NotificationModel> _filtered(List<NotificationModel> all) {
    switch (_selectedTab) {
      case 1:
        return all.where((n) => n.title.toLowerCase().contains('order')).toList();
      case 2:
        return all
            .where((n) => n.title.toLowerCase().contains('promo') ||
                n.title.toLowerCase().contains('promotion'))
            .toList();
      default:
        return all;
    }
  }

  bool _isToday(NotificationModel n) {
    if (n.createdAt == null) return false;
    final now = DateTime.now();
    final dt = n.createdAt!.toDate();
    return dt.year == now.year && dt.month == now.month && dt.day == now.day;
  }

  String _formatTime(NotificationModel n) {
    if (n.createdAt == null) return '';
    final dt = n.createdAt!.toDate();
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  IconData _iconFor(String title) {
    final t = title.toLowerCase();
    if (t.contains('promo')) return Icons.local_offer_outlined;
    if (t.contains('pick')) return Icons.directions_bike_outlined;
    if (t.contains('deliver')) return Icons.local_shipping_outlined;
    if (t.contains('cancel') || t.contains('reject')) return Icons.cancel_outlined;
    return Icons.notifications_outlined;
  }

  Color _iconColorFor(String title) {
    final t = title.toLowerCase();
    if (t.contains('promo')) return Colors.orange;
    if (t.contains('cancel') || t.contains('reject')) return AppColors.error;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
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
      body: Consumer<NotificationViewModel>(
        builder: (context, vm, _) {
          final filtered = _filtered(vm.notifications);
          final todayItems = filtered.where(_isToday).toList();
          final yesterdayItems = filtered.where((n) => !_isToday(n)).toList();

          return Column(
            children: [
              // ── Tab ──────────────────────────────────────────────────────
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
                  children: [
                    _tabChip(0, 'All'),
                    const SizedBox(width: 8),
                    _tabChip(1, 'Order'),
                    const SizedBox(width: 8),
                    _tabChip(2, 'Promotion'),
                  ],
                ),
              ),

              // ── List ─────────────────────────────────────────────────────
              Expanded(
                child: vm.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : filtered.isEmpty
                        ? _buildEmpty()
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                            children: [
                              if (todayItems.isNotEmpty) ...[
                                _sectionLabel('Today'),
                                ...todayItems.map((n) => _notifCard(n)),
                              ],
                              if (yesterdayItems.isNotEmpty) ...[
                                _sectionLabel('Yesterday'),
                                ...yesterdayItems.map((n) => _notifCard(n)),
                              ],
                            ],
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _tabChip(int index, String label) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE0E0E0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.gray,
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.gray,
        ),
      ),
    );
  }

  Widget _notifCard(NotificationModel n) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: n.isRead ? Colors.white : AppColors.lightBlue,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: n.isRead
              ? const Color(0xFFEEEEEE)
              : AppColors.primary.withOpacity(0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _iconColorFor(n.title).withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _iconFor(n.title),
              color: _iconColorFor(n.title),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        n.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.darkGray1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      _formatTime(n),
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.gray),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  n.message,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.darkGray3, height: 1.4),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined,
              size: 64, color: AppColors.gray),
          SizedBox(height: 12),
          Text(
            'No notifications yet',
            style: TextStyle(color: AppColors.gray, fontSize: 15),
          ),
        ],
      ),
    );
  }
}