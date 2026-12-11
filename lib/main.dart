import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

// Theme
import 'core/theme/app_theme.dart';

// ViewModels
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/laundry_viewmodel.dart';
import 'viewmodels/order_viewmodel.dart';
import 'viewmodels/notification_viewmodel.dart';
import 'viewmodels/chat_viewmodel.dart';
import 'viewmodels/promo_viewmodel.dart';
import 'viewmodels/booking_viewmodel.dart';

// Views
import 'views/splash/splash_view.dart';
import 'views/onboarding/onboarding_view.dart';
import 'views/auth/login_view.dart';
import 'views/auth/register_view.dart';
import 'views/auth/otp_view.dart';
import 'views/home/main_navigation_view.dart';
import 'views/market/laundry_detail_view.dart';
import 'views/booking/booking_view.dart';
import 'views/booking/pickup_location_view.dart';
import 'views/booking/payment_view.dart';
import 'views/notification/notification_view.dart';

// Models
import 'models/order_model.dart';
import 'views/order/order_detail_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),       // FIX: tambah
        ChangeNotifierProvider(create: (_) => LaundryViewModel()),
        ChangeNotifierProvider(create: (_) => OrderViewModel()),      // FIX: hapus duplikat
        ChangeNotifierProvider(create: (_) => NotificationViewModel()),
        ChangeNotifierProvider(create: (_) => ChatViewModel()),
        ChangeNotifierProvider(create: (_) => PromoViewModel()),
        ChangeNotifierProvider(create: (_) => BookingViewModel()),      // FIX: tambah
      ],
      child: const WashMateApp(),
    ),
  );
}

class WashMateApp extends StatelessWidget {
  const WashMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WashMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',

      routes: {
        '/': (context) => const SplashView(),

        // FIX: Tambah '/language' sebagai alias ke onboarding
        // agar tidak crash jika masih ada kode yang pakai route lama
        '/language': (context) => const OnboardingScreen(),

        '/onboarding': (context) => const OnboardingScreen(),

        '/login': (context) => LoginScreen(),

        '/register': (context) => const RegisterScreen(),

        '/otp': (context) => const OtpScreen(),

        '/home': (context) => const MainNavigationScreen(),

        '/laundry-detail': (context) => const LaundryDetailScreen(),

        '/booking': (context) => const BookingScreen(),

        '/pickup': (context) => const PickupLocationScreen(),

        '/payment': (context) => const PaymentScreen(),   // FIX: tambah

        '/notification': (context) => const NotificationScreen(), // FIX: tambah
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/order-detail') {
          final order = settings.arguments as OrderModel;
          return MaterialPageRoute(
            builder: (_) => OrderDetailScreen(order: order),
          );
        }
        return null;
      },
    );
  }
}