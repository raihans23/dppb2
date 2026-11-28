import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'utils/app_routes.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/feature_placeholder_screen.dart';

void main() {
  runApp(const TransiStockApp());
}

class TransiStockApp extends StatelessWidget {
  const TransiStockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TransiStock',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: AppRoutes.login,

      routes: {
        AppRoutes.login: (context) =>
            const LoginScreen(),

        AppRoutes.dashboard: (context) =>
            const DashboardScreen(),

        AppRoutes.products: (context) =>
            const FeaturePlaceholderScreen(
              title: 'Manajemen Produk',
              description: 'Kelola data dan stok produk toko.',
              icon: Icons.inventory_2,
            ),

        AppRoutes.cart: (context) =>
            const FeaturePlaceholderScreen(
              title: 'Keranjang POS',
              description: 'Kelola keranjang dan pembayaran.',
              icon: Icons.shopping_cart,
            ),

        AppRoutes.transactions: (context) =>
            const FeaturePlaceholderScreen(
              title: 'Riwayat Transaksi',
              description: 'Lihat seluruh transaksi penjualan.',
              icon: Icons.receipt_long,
            ),

        AppRoutes.distribution: (context) =>
            const FeaturePlaceholderScreen(
              title: 'Distribusi Stok',
              description: 'Distribusikan stok kepada kasir.',
              icon: Icons.local_shipping,
            ),
      },
    );
  }
}
