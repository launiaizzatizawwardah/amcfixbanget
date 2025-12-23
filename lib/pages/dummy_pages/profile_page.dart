import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/profile_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E8BC0),
        centerTitle: true,
        title: const Text(
          "Profil",
          style: TextStyle(
            fontFamily: "LexendExa",
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (c.nama.value.isEmpty) {
          return const Center(child: Text("Data profil tidak tersedia"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ================= HEADER PROFILE =================
              GestureDetector(
                onTap: () => _showSwitchRM(context, c),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 42,
                      backgroundColor: Color(0xFF2E8BC0),
                      child: Icon(Icons.person, size: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      c.nama.value,
                      style: const TextStyle(
                        fontFamily: "LexendExa",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "RM: ${c.rm.value}",
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Icon(Icons.keyboard_arrow_down_rounded, size: 28),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ================= DETAIL CARD =================
              _infoCard(
                children: [
                  _infoRow("Nomor WhatsApp", c.wa.value),
                  _divider(),
                  _infoRow("Alamat", c.alamat.value),
                  _divider(),
                  _infoRow("Tanggal Lahir", c.tglLahir.value),
                  _divider(),
                  _infoRow(
                    "Jenis Kelamin",
                    c.sex.value == "L" ? "Laki-laki" : "Perempuan",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ================= LOGOUT =================
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF2E8BC0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => _confirmLogout(),
                  child: const Text(
                    "Log Out",
                    style: TextStyle(
                      fontFamily: "LexendExa",
                      fontSize: 14,
                      color: Color(0xFF2E8BC0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ============================================================
  //  INFO CARD
  // ============================================================
  Widget _infoCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value.isEmpty ? "-" : value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Divider(height: 1),
    );
  }

  // ============================================================
  //  SWITCH RM BOTTOM SHEET
  // ============================================================
  void _showSwitchRM(BuildContext context, ProfileController c) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Obx(() {
          if (c.pasienList.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: Text("Tidak ada data pasien")),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Pilih Rekam Medis",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                ...c.pasienList.map((p) {
                  return ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(p["nama_pas"]),
                    subtitle: Text("RM: ${p["no_cm"]}"),
                    onTap: () {
                      c.pilihRM(p);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ],
            ),
          );
        });
      },
    );
  }

  // ============================================================
  //  LOGOUT CONFIRM
  // ============================================================
  void _confirmLogout() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          "Konfirmasi Logout",
          style: TextStyle(
            fontFamily: "LexendExa",
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        content: const Text(
          "Apakah Anda yakin ingin keluar?",
          style: TextStyle(
            fontFamily: "LexendExa",
            fontSize: 13,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E8BC0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Get.back();
              Get.offAllNamed("/home");
            },
            child: const Text(
              "Ya, Log Out",
              style: TextStyle(
                fontFamily: "LexendExa",
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
