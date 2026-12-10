// Langkah 4 — Mendaftarkan Provider
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/catalog_screen.dart';

void main() {
  runApp(
    // Bungkus aplikasi agar CartProvider bisa diakses dari semua halaman.
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const CatalogScreen(),
      routes: {
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}

// Tugas 4 (nilai tambahan) - Refactoring challenge:
// Versi Riverpod dari aplikasi ini ada di proyek terpisah
// PemrogramanMobile-P4-Riverpod, lihat laporan untuk perbandingannya.
