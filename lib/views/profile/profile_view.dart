import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../viewmodels/auth_viewmodel.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().user;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ── Header ────────────────────────────────────────────────────
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
              child: Column(
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.lightBlue,
                    backgroundImage: (user?.photoUrl.isNotEmpty ?? false)
                        ? NetworkImage(user!.photoUrl)
                        : null,
                    child: (user?.photoUrl.isEmpty ?? true)
                        ? Text(
                            user?.name.isNotEmpty == true
                                ? user!.name[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          )
                        : null,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    user?.name ?? 'User',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkGray1,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    user?.email ?? '',
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.gray),
                  ),

                  const SizedBox(height: 4),

                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'ID: ${user?.uid.substring(0, 8).toUpperCase() ?? '-'}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ── Menu Items ────────────────────────────────────────────────
            _menuSection(context, [
              _menuItem(
                icon: Icons.receipt_long_outlined,
                label: 'Price List',
                onTap: () => Navigator.pushNamed(context, '/home'),
              ),
              _menuItem(
                icon: Icons.local_laundry_service_outlined,
                label: 'Order History',
                onTap: () => Navigator.pushNamed(context, '/home'),
              ),
              _menuItem(
                icon: Icons.chat_bubble_outline,
                label: 'Customer Support',
                onTap: () => Navigator.pushNamed(context, '/home'),
              ),
              _menuItem(
                icon: Icons.local_offer_outlined,
                label: 'Promotion',
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.notifications_outlined,
                label: 'Notifications',
                onTap: () => Navigator.pushNamed(context, '/notification'),
              ),
            ]),

            const SizedBox(height: 8),

            _menuSection(context, [
              _menuItem(
                icon: Icons.info_outline,
                label: 'About Us',
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.phone_outlined,
                label: 'Contact Us',
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.description_outlined,
                label: 'Terms & Conditions',
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.help_outline,
                label: 'How to Use',
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.settings_outlined,
                label: 'Setting',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 8),

            // ── Logout ────────────────────────────────────────────────────
            _menuSection(context, [
              _menuItem(
                icon: Icons.logout,
                label: 'Log Out',
                color: AppColors.error,
                onTap: () => _showLogoutDialog(context),
              ),
            ]),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _menuSection(BuildContext context, List<Widget> items) {
    return Container(
      color: Colors.white,
      child: Column(
        children: items
            .asMap()
            .entries
            .map((e) => Column(
                  children: [
                    e.value,
                    if (e.key < items.length - 1)
                      const Divider(height: 1, indent: 56),
                  ],
                ))
            .toList(),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    final c = color ?? AppColors.darkGray2;
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: (color ?? AppColors.primary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? AppColors.primary, size: 20),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: c,
        ),
      ),
      trailing: Icon(Icons.chevron_right,
          color: color ?? AppColors.gray, size: 20),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Log Out',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: const Text('Are you sure you want to Log Out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: AppColors.gray)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            onPressed: () async {
              Navigator.pop(context);
              await context.read<AuthViewModel>().logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            child: const Text('Log Out',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}