import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String kategoriDokter;

  const DetailPage({super.key, required this.kategoriDokter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FOTO DOKTER KOTAK BESAR
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: AssetImage(
                    'assets/dokter.jpg',
                  ), // Pastikan file gambar ada
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // NAMA DOKTER & ICON HEART
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "dr. Ahmad Hidayat",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      kategoriDokter,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.red),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 20),

            // JADWAL PRAKTIK
            const Text(
              "JADWAL PRAKTIK",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Text(
              "Mon - Fri, 9.00 AM - 5.00 PM",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),

            // BIOGRAFI SINGKAT
            const Text(
              "BIOGRAFI SINGKAT",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Text(
              "Dokter spesialis dengan pengalaman lebih dari 10 tahun di bidang klinik umum.",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),

            // RATING BINTANG
            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 20),
                Icon(Icons.star, color: Colors.amber, size: 20),
                Icon(Icons.star, color: Colors.amber, size: 20),
                Icon(Icons.star, color: Colors.amber, size: 20),
                Icon(Icons.star, color: Colors.amber, size: 20),
                SizedBox(width: 8),
                Text(
                  "4.5",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),

            // TOMBOL BUAT JANJI TEMU (MEMBUKA DIALOG POP-UP)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Sesuai gambar ketiga, konfirmasi muncul sebagai Pop-up / Dialog
                    _showKonfirmasiDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      0xFF1E293B,
                    ), // Warna Navy gelap sesuai gambar
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Buat Janji Temu",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FUNGSI UNTUK MENAMPILKAN DIALOG POP-UP KONFIRMASI
  void _showKonfirmasiDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.all(20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ikon kalender kecil biru di atas teks
              const Icon(
                Icons.calendar_month,
                size: 40,
                color: Colors.lightBlue,
              ),
              const SizedBox(height: 15),
              const Text(
                "Konfirmasi Janji Temu",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                "Ingin menjadwalkan konsultasi dengan dr. Ahmad Hidayat?",
                style: TextStyle(fontSize: 13, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Tombol Batal & OK berdampingan
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.lightBlue),
                      minimumSize: const Size(90, 38),
                    ),
                    child: const Text(
                      "Batal",
                      style: TextStyle(color: Colors.lightBlue),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Tutup dialog
                      Navigator.pop(context);
                      // Tampilkan snackbar sukses
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Janji Temu Berhasil Dibuat"),
                        ),
                      );
                      // Kembali langsung ke HomePage
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      minimumSize: const Size(90, 38),
                    ),
                    child: const Text(
                      "OK",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
