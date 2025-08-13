import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:study_club/detailproduk.dart';
import 'package:intl/intl.dart'; // untuk format harga

class Home extends StatefulWidget {
  const Home({super.key, required this.title});
  final String title;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // formatter harga
  final NumberFormat currencyFormat = NumberFormat('#,###', 'id_ID');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          "Study Club",
          style: GoogleFonts.michroma(
            color: const Color.fromARGB(255, 255, 196, 0),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Rekomendasi",
            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 0.70,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: <Widget>[
              listItem(
                nama: "iPhone 12",
                harga: 6000000,
                gambar:
                    "https://cdn.alloallo.media/catalog/product/apple/iphone/iphone-12/iphone-12-white.jpg",
                detail:
                    "iPhone 12 menghadirkan layar Super Retina XDR 6,1 inci yang tajam, performa cepat dengan chip A14 Bionic, kamera ganda 12MP untuk hasil foto dan video jernih, desain ramping tahan air, serta dukungan jaringan 5G untuk koneksi internet super cepat.",
              ),
              listItem(
                nama: "Daiwa Scarlet Figure",
                harga: 100000,
                gambar:
                    "https://media.entertainmentearth.com/assets/images/6c71627e7b774ac586e90a3b8ab4ccaaxl.jpg",
                detail:
                    "Action figure Daiwa Scarlet dari seri Uma Musume: Pretty Derby ini menghadirkan detail yang memukau dengan tinggi sekitar 22 cm dan terbuat dari bahan PVC serta ABS berkualitas tinggi. Menampilkan kostum balap ikonik dengan warna cerah dan pose dinamis, figure ini benar-benar mencerminkan semangat kompetitif karakter Daiwa Scarlet. Setiap detail, mulai dari ekspresi wajah hingga lipatan kostum, dibuat dengan presisi tinggi sehingga cocok untuk kolektor maupun penggemar anime. Produk ini dikemas dalam box original dan dilengkapi base display, sehingga aman untuk dikoleksi atau dijadikan pajangan.",
              ),
              listItem(
                nama: "DAP Hiby R4",
                harga: 3180000,
                gambar:
                    "https://store.hiby.com/cdn/shop/files/R4-black-_4.png?v=1749697353",
                detail:
                    "Hiby R4 adalah Digital Audio Player (DAP) berkualitas tinggi yang dirancang untuk pecinta musik dengan dukungan resolusi audio hingga Hi-Res, menggunakan DAC kelas premium untuk menghasilkan suara jernih dan detail. Dilengkapi layar sentuh responsif, sistem operasi Android dengan dukungan berbagai aplikasi streaming, serta desain portabel dan baterai tahan lama, Hiby R4 menjadi pilihan ideal untuk menikmati musik berkualitas di mana saja.",
              ),
              listItem(
                nama: "Katana",
                harga: 530000,
                gambar:
                    "https://cdn11.bigcommerce.com/s-99kn4fj7jr/images/stencil/500x659/products/302/560/88ABK_1__82029.1607300813.jpg?c=1",
                detail: "cocok untuk tawuran",
              ),
              listItem(
                nama: "Moondrop GRAVITY RAYS",
                harga: 9000000,
                gambar:
                    "https://csi-zone.id/cdn/shop/files/1_db112df9-5ee2-4fbc-bcfa-e6222630a800.png?v=1750467759",
                detail:
                    "Moondrop GRAVITY RAYS adalah IEM (In-Ear Monitor) gaming kelas premium yang menggabungkan dynamic driver 10 mm dan planar magnetic driver 6 mm untuk menghasilkan suara detail, jernih, dan respons cepat. Desainnya menggunakan cangkang resin medis hasil 3D-printing yang ergonomis, ringan, dan nyaman dipakai dalam sesi gaming panjang. Dilengkapi kabel USB-C dengan sound card DSP Hi-Fi, NPU untuk noise-cancellation mikrofon berbasis AI, serta dukungan pengaturan EQ yang dapat disinkronkan dan disimpan langsung di DSP. Memiliki impedansi 30 Ω, sensitivitas 120 dB/Vrms, respon frekuensi 7 Hz–39 kHz, dan THD ≤ 0,05%, Moondrop GRAVITY RAYS siap memberikan pengalaman audio imersif baik untuk gaming maupun mendengarkan musik.",
              ),
            ],
          ),
        ],
      ),

      bottomNavigationBar: Container(
        height: 80,
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/');
              },
              child: const Icon(
                Icons.home,
                size: 30,
                color: Color.fromARGB(255, 255, 196, 0),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/search');
              },
              child: const Icon(Icons.search, size: 30, color: Colors.grey),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: const Icon(Icons.person, size: 30, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget listItem({
    required String nama,
    required int harga,
    required String gambar,
    required String detail,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Image.network(
              gambar,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "Rp ${currencyFormat.format(harga)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 105, 59),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailProduk(
                        nama: nama,
                        gambar: gambar,
                        harga: harga,
                        detail: detail,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 196, 0),
                  foregroundColor: Colors.black,
                ),
                child: const Text("Detail"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
