import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:state_management_demo/main.dart';
import 'package:state_management_demo/providers/cart_provider.dart';

void main() {
  testWidgets('Tambah barang lalu checkout mengosongkan keranjang',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first); // tambah Laptop
    await tester.pumpAndSettle(); // animasi SnackBar muncul
    await tester.pump(const Duration(seconds: 5)); // tunggu SnackBar hilang
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  testWidgets('Hapus item di keranjang memperbarui daftar, total, dan badge',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    // Format Rupiah tampil di katalog
    expect(find.text('Rp 10.000.000'), findsOneWidget);
    expect(find.text('Rp 200.000'), findsOneWidget);
    expect(find.text('Rp 500.000'), findsOneWidget);

    // Badge awalnya tersembunyi
    Badge badge = tester.widget(find.byType(Badge));
    expect(badge.isLabelVisible, isFalse);

    // Tambah Laptop dan Mouse
    final addButtons = find.byIcon(Icons.add);
    await tester.tap(addButtons.at(0));
    await tester.pump();
    await tester.tap(addButtons.at(1));
    await tester.pumpAndSettle();

    badge = tester.widget(find.byType(Badge));
    expect(badge.isLabelVisible, isTrue);
    expect(find.text('2'), findsOneWidget);

    // Buka halaman keranjang
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Total: Rp 10.200.000'), findsOneWidget);

    // Hapus Laptop (item pertama)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pump();

    expect(find.text('Laptop'), findsNothing);
    expect(find.text('Mouse'), findsOneWidget);
    expect(find.text('Total: Rp 200.000'), findsOneWidget);

    // Hapus Mouse (item tersisa)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pump();

    expect(find.text('Keranjang kosong'), findsOneWidget);
    expect(find.text('Total: Rp 0'), findsOneWidget);
  });
}
