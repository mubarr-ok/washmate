import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../chat/chat_view.dart';
import '../market/market_view.dart';
import '../order/order_view.dart';
import '../profile/profile_view.dart';
import 'home_view.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      MainNavigationScreenState();
}

// Public state agar bisa di-access dari luar via GlobalKey
class MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  void switchToTab(int index) {
    setState(() => currentIndex = index);
  }

  final List<Widget> pages = const [
    HomeScreen(),
    MarketScreen(),
    OrderScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  final List<IconData> icons = const [
    Icons.home_outlined,
    Icons.receipt_long_outlined,
    Icons.local_laundry_service_outlined,
    Icons.chat_bubble_outline,
    Icons.person_outline,
  ];

  final List<String> labels = const [
    'Home',
    'Price List',
    'Order',
    'Chat',
    'My Account',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        height: 72,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 12, color: Colors.black12),
          ],
        ),
        child: Row(
          children: List.generate(icons.length, (index) {
            final isActive = currentIndex == index;
            return Expanded(
              child: InkWell(
                onTap: () => setState(() => currentIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ── Icon dengan badge untuk Order (index 2) ────────
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: isActive ? 48 : 28,
                            height: isActive ? 48 : 28,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppColors.primary
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                              boxShadow: isActive
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary
                                            .withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Icon(
                              icons[index],
                              color: isActive
                                  ? Colors.white
                                  : AppColors.gray,
                              size: isActive ? 26 : 24,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 250),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isActive ? AppColors.primary : AppColors.gray,
                        ),
                        child: Text(
                          labels[index],
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}