import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/routes/app_routes.dart';

class AntrianFarmasiPage extends StatelessWidget {
  const AntrianFarmasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 🔹 Background marble
          Positioned.fill(
            child: Image.asset(
              'assets/images/background-marble.png',
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 Header biru elegan (judul geser kiri & sejajar panah)
          Container(
            height: 95,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF2E8BC0),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Get.offAllNamed(AppRoutes.home1),
                  ),

                  // 🔹 Judul geser kiri
                  const Text(
                    "Antrian Farmasi",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'LexendExa',
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Konten utama
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 150, 16, 0),
            child: Column(
              children: [
                const SizedBox(height: 5),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: const [
                      _AntrianCard(
                        title: "Antrian A (Non Racik)",
                        currentNumber: "A014",
                      ),
                      _AntrianCard(
                        title: "Antrian B (Racik)",
                        currentNumber: "B007",
                      ),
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
}

// ============================================================
// 🔹 COMPONENT KARTU ANTRIAN — CLEAN TANPA ICON/FOOTER EKSTRA
// ============================================================
class _AntrianCard extends StatelessWidget {
  final String title;
  final String currentNumber;

  const _AntrianCard({
    required this.title,
    required this.currentNumber,
  });

  @override
  Widget build(BuildContext context) {
    final Color primary = const Color(0xFF2E8BC0);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.95),
              Colors.blue.shade50.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: primary.withOpacity(0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: primary.withOpacity(0.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // 🔹 Judul (tanpa badge "sedang berjalan")
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: primary,
                      fontFamily: 'LexendExa',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // 🔹 Nomor besar
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: primary.withOpacity(0.05),
                      border: Border.all(
                        color: primary.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Nomor saat ini",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 11,
                            fontFamily: 'LexendExa',
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          currentNumber,
                          style: TextStyle(
                            color: primary,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            fontFamily: 'LexendExa',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
