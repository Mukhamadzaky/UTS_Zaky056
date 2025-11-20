import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasitest1/main.dart'; // Ganti dengan nama package Anda

void main() {
  testWidgets('Dashboard loads all required components', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Soal 2: Profil Mahasiswa (Harus muncul di HomePage)
    expect(find.text('Mukhamad Zaky'), findsOneWidget);
    expect(find.text('NIM: 231080200056'), findsOneWidget);
    expect(find.text('Informatika'), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget); // Tombol "Lihat Detail"
    expect(find.byType(CircleAvatar), findsAtLeastNWidgets(7)); // 1 untuk mahasiswa + 6 untuk kontak

    // Soal 3: Daftar Kontak (Harus muncul di HomePage)
    expect(find.text('Febri'), findsOneWidget);
    expect(find.text('0812-3456-7890'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);

    expect(find.text('Gavril'), findsOneWidget);
    expect(find.text('0823-4567-8901'), findsOneWidget);
    expect(find.text('Offline'), findsOneWidget);

    expect(find.text('Bimas'), findsOneWidget);
    expect(find.text('0834-5678-9012'), findsOneWidget); // Nomor ini muncul 2x, jadi total 2x
    expect(find.text('Away'), findsOneWidget);

    expect(find.text('Bagas'), findsOneWidget);
    expect(find.text('0834-5678-9012'), findsOneWidget); // Nomor ini muncul 2x, jadi total 2x
    expect(find.text('Away'), findsOneWidget);

    expect(find.text('Irfan'), findsOneWidget);
    expect(find.text('Yogi'), findsOneWidget);

    expect(find.byIcon(Icons.call), findsNWidgets(6)); // 6 tombol panggil

    // Soal 4: Struktur Layout di HomePage
    // 1 Card (mahasiswa) + 6 Card (kontak) = 7 Card
    expect(find.byType(Card), findsNWidgets(7));
    // 3 ListTile (kategori produk: Elektronik, Makanan, Minuman)
    expect(find.byType(ListTile), findsNWidgets(3));

    // --- Tes Produk (Soal 1) ---
    // Klik ListTile untuk kategori "Elektronik" untuk pergi ke ProductListPage
    await tester.tap(find.text('Elektronik'));
    await tester.pumpAndSettle(); // Tunggu pindah halaman

    // Sekarang di ProductListPage, cek produk muncul
    expect(find.text('Laptop'), findsOneWidget);
    expect(find.text('Rp 15000000'), findsOneWidget);
    expect(find.byIcon(Icons.laptop), findsOneWidget);

    expect(find.text('Smartphone'), findsOneWidget);
    expect(find.text('Rp 8000000'), findsOneWidget);
    expect(find.byIcon(Icons.phone_android), findsOneWidget);

    expect(find.text('Headphone'), findsOneWidget);
    expect(find.text('Rp 1200000'), findsOneWidget);
    expect(find.byIcon(Icons.headphones), findsOneWidget);

    expect(find.text('Mouse'), findsOneWidget);
    expect(find.text('Rp 250000'), findsOneWidget);
    expect(find.byIcon(Icons.mouse), findsOneWidget);

    expect(find.text('Keyboard'), findsOneWidget);
    expect(find.text('Rp 750000'), findsOneWidget);
    expect(find.byIcon(Icons.keyboard), findsOneWidget);

    expect(find.text('Monitor'), findsOneWidget);
    expect(find.text('Rp 3500000'), findsOneWidget);
    expect(find.byIcon(Icons.desktop_windows), findsOneWidget);

    expect(find.text('Webcam'), findsOneWidget);
    expect(find.text('Rp 1200000'), findsOneWidget);
    expect(find.byIcon(Icons.videocam), findsOneWidget);

    expect(find.text('Speaker'), findsOneWidget);
    expect(find.text('Rp 900000'), findsOneWidget);
    expect(find.byIcon(Icons.speaker), findsOneWidget);
  });

  testWidgets('Tapping "Lihat Detail" shows snackbar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Lihat Detail'));
    await tester.pumpAndSettle();

    expect(find.text('Detail mahasiswa ditampilkan'), findsOneWidget);
  });

  testWidgets('Tapping call button shows dialog and snackbar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.call).first);
    await tester.pumpAndSettle();

    expect(find.text('Panggilan'), findsOneWidget);
    expect(find.textContaining('Menelepon'), findsOneWidget);

    await tester.tap(find.text('Panggil'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Memanggil'), findsOneWidget);
  });
}