import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Transaksi extends StatelessWidget {
  final String namaProduk;
  final int harga;
  final String gambar;
  final String detail;
  final int jumlah;

  Transaksi({
    super.key,
    required this.namaProduk,
    required this.harga,
    required this.gambar,
    required this.detail,
    required this.jumlah,
  });

  final NumberFormat currencyFormat = NumberFormat('#,###', 'id_ID');

  @override
  Widget build(BuildContext context) {
    final int total = harga * jumlah;

    return Scaffold(
      appBar: AppBar(title: const Text("Transaksi")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(gambar, height: 150),
            const SizedBox(height: 16),
            Text(
              namaProduk,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Harga Satuan: Rp ${currencyFormat.format(harga)}"),
            Divider(),
            Text("Jumlah: $jumlah"),
            Divider(),
            Text("Deskripsi: $detail", textAlign: TextAlign.justify),
            Divider(),
            const SizedBox(height: 8),
            Text(
              "Total: Rp ${currencyFormat.format(total)}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pembayaran berhasil!")),
                  );
                  Navigator.pop(context);
                },
                child: const Text("Bayar Sekarang"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
