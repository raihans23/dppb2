
import 'package:flutter/material.dart';

import '../utils/app_routes.dart';
import '../config/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {
        'title': 'Produk',
        'icon': Icons.inventory_2,
        'route': AppRoutes.products,
      },
      {
        'title': 'Keranjang POS',
        'icon': Icons.shopping_cart,
        'route': AppRoutes.cart,
      },
      {
        'title': 'Transaksi',
        'icon': Icons.receipt_long,
        'route': AppRoutes.transactions,
      },
      {
        'title': 'Distribusi Stok',
        'icon': Icons.local_shipping,
        'route': AppRoutes.distribution,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TransiStock',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.login,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Kelola inventaris dan transaksi toko Anda.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TransiStock Overview',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Inventory Management System',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Menu Utama',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.builder(
                itemCount: menus.length,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.3,
                ),

                itemBuilder: (context, index) {
                  final menu = menus[index];

                  return Card(
                    elevation: 1,
                    color: Colors.white,

                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),

                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          menu['route'] as String,
                        );
                      },

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            menu['icon'] as IconData,
                            size: 35,
                            color: AppTheme.primaryColor,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            menu['title'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

