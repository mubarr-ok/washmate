import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../models/laundry_model.dart';
import '../../models/service_model.dart';
import '../../viewmodels/booking_viewmodel.dart';

class LaundryDetailScreen extends StatefulWidget {
  const LaundryDetailScreen({super.key});

  @override
  State<LaundryDetailScreen> createState() => _LaundryDetailScreenState();
}

class _LaundryDetailScreenState extends State<LaundryDetailScreen> {
  LaundryModel? _laundry;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Ambil laundry dari argument navigasi
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is LaundryModel && _laundry == null) {
      _laundry = arg;

      // Set laundry di ViewModel dan load services-nya
      final vm = context.read<BookingViewModel>();
      vm.setLaundry(_laundry!);
      vm.loadServices(_laundry!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_laundry == null) {
      return const Scaffold(
        body: Center(child: Text('Laundry tidak ditemukan.')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: Consumer<BookingViewModel>(
        builder: (context, vm, _) {
          return Stack(
            children: [
              CustomScrollView(
                slivers: [
                  // ── Hero Image + AppBar ───────────────────────────────────
                  SliverAppBar(
                    expandedHeight: 220,
                    pinned: true,
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.darkGray1,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: _laundry!.image.isNotEmpty
                          ? Image.network(
                              _laundry!.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _imagePlaceholder(),
                            )
                          : _imagePlaceholder(),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Info Laundry ────────────────────────────────
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  _laundry!.name,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.darkGray1,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _laundry!.isOpen
                                      ? Colors.green.withOpacity(0.12)
                                      : Colors.red.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  _laundry!.isOpen ? 'Open' : 'Closed',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: _laundry!.isOpen
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Rating
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 18),
                              const SizedBox(width: 4),
                              Text(
                                _laundry!.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.darkGray2,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(Icons.location_on_outlined,
                                  color: AppColors.gray, size: 16),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  _laundry!.address,
                                  style: const TextStyle(
                                      color: AppColors.gray, fontSize: 13),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),

                          if (_laundry!.description.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              _laundry!.description,
                              style: const TextStyle(
                                  color: AppColors.darkGray3,
                                  fontSize: 13,
                                  height: 1.5),
                            ),
                          ],

                          const SizedBox(height: 24),

                          // ── Daftar Services ─────────────────────────────
                          const Text(
                            'Services',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkGray1,
                            ),
                          ),

                          const SizedBox(height: 12),

                          if (vm.isLoading)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else if (vm.services.isEmpty)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'Tidak ada layanan tersedia.',
                                  style: TextStyle(color: AppColors.gray),
                                ),
                              ),
                            )
                          else
                            ...vm.services.map(
                              (service) => _serviceCard(vm, service),
                            ),

                          // Padding bawah agar tidak tertutup bottom bar
                          const SizedBox(height: 120),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // ── Bottom Summary + Book Button ────────────────────────────
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: _buildBottomBar(vm),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _serviceCard(BookingViewModel vm, ServiceModel service) {
    final qty = vm.getQty(service.serviceId);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: qty > 0
              ? AppColors.primary.withOpacity(0.4)
              : const Color(0xFFEEEEEE),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.local_laundry_service,
                color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),

          // Nama & Harga
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.darkGray1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'IDR ${service.pricePerKg.toStringAsFixed(0)} / kg',
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13),
                ),
                Text(
                  'Est. ${service.estimatedHour} jam',
                  style:
                      const TextStyle(color: AppColors.gray, fontSize: 12),
                ),
              ],
            ),
          ),

          // Qty Counter
          Row(
            children: [
              _counterButton(
                icon: Icons.remove,
                onTap: qty > 0
                    ? () => vm.decrementService(service.serviceId)
                    : null,
                active: qty > 0,
              ),
              SizedBox(
                width: 32,
                child: Text(
                  '$qty',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: AppColors.darkGray1,
                  ),
                ),
              ),
              _counterButton(
                icon: Icons.add,
                onTap: () => vm.incrementService(service.serviceId),
                active: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _counterButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool active,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon,
            size: 16, color: active ? Colors.white : AppColors.gray),
      ),
    );
  }

  Widget _buildBottomBar(BookingViewModel vm) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, -4)),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (vm.hasSelectedServices) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Sub Total',
                    style:
                        TextStyle(color: AppColors.gray, fontSize: 13)),
                Text(
                  'IDR ${vm.subtotal.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Service Fee',
                    style:
                        TextStyle(color: AppColors.gray, fontSize: 13)),
                Text(
                  'IDR ${vm.serviceFee.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ],
            ),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: AppColors.darkGray1),
                ),
                Text(
                  'IDR ${vm.total.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: vm.hasSelectedServices
                    ? AppColors.primary
                    : AppColors.gray,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: vm.hasSelectedServices
                  ? () => Navigator.pushNamed(context, '/pickup')
                  : null,
              child: const Text(
                'Book Now — Set Pickup Location',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: AppColors.lightBlue,
      child: const Center(
        child: Icon(Icons.local_laundry_service,
            size: 64, color: AppColors.primary),
      ),
    );
  }
}