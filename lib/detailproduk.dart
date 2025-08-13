import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_club/transaksi.dart';

class DetailProduk extends StatefulWidget {
  final String nama;
  final String gambar;
  final int harga;
  final String detail;

  const DetailProduk({
    super.key,
    required this.nama,
    required this.gambar,
    required this.harga,
    required this.detail,
  });

  @override
  State<DetailProduk> createState() => _DetailProdukState();
}

class _DetailProdukState extends State<DetailProduk> {
  final NumberFormat currencyFormat = NumberFormat('#,###', 'id_ID');

  void _showBeliPopup() {
    int jumlah = 1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Beli ${widget.nama}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Input jumlah
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Jumlah:"),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (jumlah > 1) {
                                setModalState(() => jumlah--);
                              }
                            },
                            icon: const Icon(
                              Icons.remove_circle,
                              color: Colors.red,
                            ),
                          ),
                          Text(
                            jumlah.toString(),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setModalState(() => jumlah++);
                            },
                            icon: const Icon(
                              Icons.add_circle,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Text(
                    "Total: Rp ${currencyFormat.format(widget.harga * jumlah)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.pop(context); // Tutup popup
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Transaksi(
                              namaProduk: widget.nama,
                              harga: widget.harga,
                              gambar: widget.gambar,
                              detail: widget.detail,
                              jumlah: jumlah, // kirim jumlah
                            ),
                          ),
                        );
                      },
                      child: const Text("Konfirmasi Beli"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail")),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(widget.gambar, fit: BoxFit.contain),
                    const SizedBox(height: 16),

                    // Nama Produk
                    Text(
                      widget.nama,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Harga
                    Text(
                      "Rp ${currencyFormat.format(widget.harga)}",
                      style: const TextStyle(fontSize: 18, color: Colors.red),
                    ),

                    // Divider setelah harga
                    const SizedBox(height: 4),
                    const Divider(thickness: 1, color: Colors.grey),
                    const SizedBox(height: 4),

                    // Judul Deskripsi
                    const Text(
                      "Deskripsi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Keterangan detail
                    Text(
                      widget.detail,
                      style: const TextStyle(fontSize: 16, height: 1.4),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Tombol Beli Sekarang
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 15),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _showBeliPopup,
              child: const Text("Beli Sekarang"),
            ),
          ),
        ],
      ),
    );
  }
}
