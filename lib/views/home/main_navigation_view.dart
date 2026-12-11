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

  late final List<Widget> pages = [
    HomeScreen(onBrowseLaundry: () => switchToTab(1)),
    MarketScreen(),
    OrderScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  final List<IconData> icons = const [
    Icons.home_outlined,
    Icons.local_laundry_service_outlined,
    Icons.receipt_long_outlined,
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
      bottomNavigationBar: Material(
        color: Colors.white,
        child: SafeArea(
          top: false,
          child: Container(
            height: 66,
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFFE9EDF1))),
            ),
            child: Row(
              children: List.generate(icons.length, (index) {
                final isActive = currentIndex == index;
                return Expanded(
                  child: Semantics(
                    button: true,
                    selected: isActive,
                    label: labels[index],
                    child: InkWell(
                      onTap: () => setState(() => currentIndex = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        curve: Curves.easeOut,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              icons[index],
                              color: isActive
                                  ? AppColors.secondary
                                  : AppColors.gray,
                              size: 23,
                            ),
                            const SizedBox(height: 4),
                            AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 180),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: isActive
                                    ? FontWeight.w800
                                    : FontWeight.w600,
                                color: isActive
                                    ? AppColors.secondary
                                    : AppColors.gray,
                              ),
                              child: Text(labels[index], maxLines: 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
