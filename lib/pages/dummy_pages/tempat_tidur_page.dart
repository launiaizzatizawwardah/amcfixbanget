import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/controllers/tempat_tidur_controller.dart';
import '/routes/app_routes.dart';

class TempatTidurPage extends StatelessWidget {
  // Memanggil controller yang menangani API
  final controller = Get.put(TempatTidurController());

  TempatTidurPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF2E8BC0);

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

          // 🔹 Header biru
          Container(
            height: 95,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: primary,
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
                    onPressed: () => Get.back(),
                  ),
                  const Text(
                    "Ketersediaan Tempat Tidur",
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

          // 🔹 Konten utama (Memanggil Data API)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 110, 16, 0),
            child: Obx(() {
              // Mengambil list dari controller (Hasil hit API)
              final list = controller.listBangsal;

              // Tampilan Loading jika data masih kosong
              if (list.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator(color: primary),
                );
              }

              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(top: 10, bottom: 20),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

                  return GestureDetector(
                    onTap: () {
                      // Navigasi detail (jika dibutuhkan)
                      // Get.toNamed(
                      //   AppRoutes.detailTempatTidur,
                      //   arguments: item,
                      // );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.96),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: primary.withOpacity(0.3),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Icon bed bulat
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: primary.withOpacity(0.1),
                            ),
                            child: const Icon(
                              Icons.bed_rounded,
                              color: primary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Nama + jumlah tersedia dari API
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.namaRuang,
                                  style: const TextStyle(
                                    color: primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    fontFamily: 'LexendExa',
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "${item.tersedia} tempat tidur tersedia",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontFamily: 'LexendExa',
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ❌ Ikon panah kanan DIHAPUS
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}