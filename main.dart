import 'package:flutter/material.dart';
import 'package:latihan_ukl/bantuan_view.dart';
import 'splash_screen.dart';
import 'dashboard_view.dart';
import 'pesanan_view.dart';
import 'akun_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tukang.com',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/dashboard': (context) => const DashboardView(),
        '/pesanan': (context) => const PesananView(),
        '/bantuan': (context) => const BantuanView(),
        '/akun': (context) => const AkunView(),
      },
    );
  }
}
