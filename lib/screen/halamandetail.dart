import 'package:flutter/material.dart';

class HalamanDetail extends StatelessWidget {
  final String menu;
  final String harga;

  const HalamanDetail({
    super.key,
    required this.menu,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, String>> detailMakanan = {
      'Naspad': {
        'deskripsi': 'Nasi Padang yang Mantap disantap ketika bulan puasa',
        'gambar': 'assets/naspad.jpg',
      },
      'Soto': {
        'deskripsi': 'Soto yang gurih dan hangat cocok dimakan saat hujan',
        'gambar': 'assets/soto.jpg',
      },
      'Bakso': {
        'deskripsi': 'Bakso mantap sampai berpikir secara logika',
        'gambar': 'assets/bakso.jpg',
      },
      'Seblak': {
        'deskripsi':
            'Seblak pedas yang membuat semangat mengerjakan tugas APSI',
        'gambar': 'assets/seblak.jpg',
      },
      'Sayur Waluh': {
        'deskripsi': 'Sayur waluh mantap gurih harumnyo',
        'gambar': 'assets/waluh.jpg',
      },
    };

    final detail = detailMakanan[menu] ??
        {
          'deskripsi': 'Deskripsi tidak tersedia.',
          'gambar': 'assets/default.jpg'
        };

    return Scaffold(
      appBar: AppBar(
        title: Text(menu),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // 🖼️ Gambar di tengah dengan ukuran sedang
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  detail['gambar']!,
                  width: 220, // lebar gambar
                  height: 180, // tinggi gambar
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              menu,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Harga: Rp $harga',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                detail['deskripsi']!,
                style: const TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
