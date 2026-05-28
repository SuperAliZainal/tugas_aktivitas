import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> daftarDokter = [
    {"nama": "Dokter Umum", "ikon": Icons.local_hospital},
    {"nama": "Dokter Gigi", "ikon": Icons.medical_services},
    {"nama": "Dokter Anak", "ikon": Icons.child_care},
    {"nama": "Dokter Hewan", "ikon": Icons.pets},
    {"nama": "Dokter Mata", "ikon": Icons.visibility},
    {"nama": "Dokter THT", "ikon": Icons.hearing},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "PRAKTIKUM PAB",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BANNER UTAMA
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage('assets/banner.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
                alignment: Alignment.bottomLeft,
                child: const Text(
                  "PRAKTIKUM PAB:\nYour Health Problem",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                itemCount: daftarDokter.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Menentukan susunan menjadi 2 kolom kotak
                  crossAxisSpacing: 15, // Jarak horizontal antar kotak
                  mainAxisSpacing: 15, // Jarak vertikal antar kotak
                  childAspectRatio: 1.1, // Rasio bentuk kotak proporsional
                ),
                itemBuilder: (context, index) {
                  return OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            kategoriDokter: daftarDokter[index]["nama"],
                          ),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFE0F2FE), // Light Blue
                      side: const BorderSide(
                        color: Color(0xFF0EA5E9),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          daftarDokter[index]["ikon"],
                          color: const Color(0xFF0369A1),
                          size: 36,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          daftarDokter[index]["nama"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF0369A1),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
