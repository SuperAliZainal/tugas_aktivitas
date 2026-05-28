import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String nama = "M Ali Zainal Abidin";
  final String nbi = "1462300220";
  final String email = "pab2026@gmail.com";
  final String alamat = "Surabaya";
  final String instagram = "pab2026";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. DEKORASI LENGKUNGAN BIRU DI ATAS
          Positioned(
            top: -200,
            left: -50,
            right: -50,
            child: Container(
              height: 360,
              decoration: const BoxDecoration(
                color: Color(0xFFE0F2FE), // Warna biru muda lembut
                shape: BoxShape.circle,
              ),
            ),
          ),

          // 2. DEKORASI LENGKUNGAN BIRU DI BAWAH
          Positioned(
            bottom: -130,
            left: -50,
            right: -50,
            child: Container(
              height: 360,
              decoration: const BoxDecoration(
                color: Color(0xFFE0F2FE), // Warna biru muda lembut
                shape: BoxShape.circle,
              ),
            ),
          ),

          // 3. KONTEN UTAMA PROFILE
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 30),

                Center(
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[200],
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                      image: const DecorationImage(
                        image: AssetImage('assets/my_profile.jpeg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // 4. DAFTAR LIST INFORMASI DENGAN GARIS PEMBATAS (DIVIDER)
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildProfileItem(Icons.person_outline, nama),
                      _buildProfileItem(Icons.phone_android_outlined, nbi),
                      _buildProfileItem(Icons.mail_outline, email),
                      _buildProfileItem(Icons.location_on_outlined, alamat),
                      _buildProfileItem(Icons.camera_alt_outlined, instagram),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET REUSABLE UNTUK BARIS DATA + STRIP GARIS BAWAH
  Widget _buildProfileItem(IconData icon, String text) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          child: Row(
            children: [
              Icon(
                icon,
                color: Colors.lightBlue,
                size: 28,
              ), // Ikon warna biru muda cerah
              const SizedBox(width: 25),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.grey, thickness: 0.5, height: 1),
      ],
    );
  }
}
