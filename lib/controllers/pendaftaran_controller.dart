import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '/pages/widget/dialog_success.dart';

class PendaftaranController extends GetxController {
  // ================= FORM STATE =================
  var selectedPasien = ''.obs;
  var tanggal = Rxn<DateTime>();
  var poli = ''.obs;
  var dokter = ''.obs;
  var kuota = 0.obs;

  // ================= PASIEN =================
  final pasienList = [
    {'nama': 'tes', 'rm': '10000001'},
    {'nama': 'Sekar Grace Herlia', 'rm': '10027878'},
    {'nama': 'NANANG SETIAWAN', 'rm': '10154280'},
  ];

  // ================= POLI =================
  final poliList = [
    "Klinik Penyakit Dalam",
    "Klinik Jantung",
    "Klinik Kulit & Kelamin",
    "Klinik Kebidanan & Kandungan",
    "Klinik Anak",
    "Klinik Mata",
    "Klinik Neurologi",
    "Klinik Psikiatri",
    "Klinik THT",
    "Klinik Orthopaedi",
    "Klinik Paru",
    "Klinik Bedah",
    "Klinik Bedah Anak",
    "Klinik Gigi",
    "Klinik Umum",
  ];

  // ================= API =================
  final baseUrl = "http://172.16.24.49:7100/api";
  final box = GetStorage();

  var isLoadingDokter = false.obs;

  // ================= DATA DOKTER =================
  RxList<Map<String, dynamic>> dokterAll = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> dokterFiltered = <Map<String, dynamic>>[].obs;

  // ================= POLI MAPPING =================
  final Map<String, String> poliMapping = {
    "Klinik Penyakit Dalam": "Penyakit Dalam",
    "Klinik Jantung": "Jantung & Pembuluh Darah",
    "Klinik Kulit & Kelamin": "Kulit & Kelamin",
    "Klinik Kebidanan & Kandungan": "Kebidanan & Kandungan",
    "Klinik Anak": "Anak",
    "Klinik Mata": "Mata",
    "Klinik Neurologi": "Neurologi (Syaraf)",
    "Klinik Psikiatri": "Psikiatri",
    "Klinik THT": "THT",
    "Klinik Orthopaedi": "Orthopaedi",
    "Klinik Paru": "Paru",
    "Klinik Bedah": "Bedah",
    "Klinik Bedah Anak": "Bedah Anak",
    "Klinik Gigi": "Gigi Umum",
    "Klinik Umum": "Klinik Umum",
  };

  @override
  void onInit() {
    super.onInit();
    fetchDokter();
  }

  // ================= FETCH DOKTER =================
  Future<void> fetchDokter() async {
    try {
      isLoadingDokter.value = true;

      final token = box.read("token");
      final res = await http.get(
        Uri.parse("$baseUrl/poli-dokter"),
        headers: {"Authorization": "Key $token"},
      );

      final decoded = jsonDecode(res.body);
      final List data = decoded['data'];

      dokterAll.value = data.map<Map<String, dynamic>>((e) {
        // ambil jam pertama yang tersedia
        String jam = '-';
        for (final h in [
          'senin',
          'selasa',
          'rabu',
          'kamis',
          'jumat',
          'sabtu',
          'minggu'
        ]) {
          if (e[h] != null && e[h] != '-') {
            jam = e[h];
            break;
          }
        }

        return {
          'nama': e['nama'], // ✅ sesuai API
          'poli': e['nama_poli'],
          'jam': jam,
          'kuota': 10, // 🔥 dummy aman
        };
      }).toList();

      dokterFiltered.clear();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memuat dokter',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoadingDokter.value = false;
    }
  }

  // ================= FILTER POLI =================
  void filterDokterByPoli(String poliUI) {
    poli.value = poliUI;
    dokter.value = '';
    kuota.value = 0;

    final poliAPI = poliMapping[poliUI] ?? poliUI;

    dokterFiltered.value = dokterAll.where((d) {
      return d['poli'].toString().toLowerCase().trim() ==
          poliAPI.toLowerCase().trim();
    }).toList();
  }

  // ================= GETTER UI =================
  List<Map<String, dynamic>> get dokterList => dokterFiltered;

  // ================= PILIH DOKTER =================
  void pilihDokter(String? val) {
    if (val == null) {
      dokter.value = '';
      kuota.value = 0;
      return;
    }

    final dok = dokterList.firstWhere(
      (d) => '${d['nama']} (${d['jam']})' == val,
      orElse: () => {'kuota': 0},
    );

    dokter.value = val;
    kuota.value = dok['kuota'] ?? 0;
  }

  // ================= TANGGAL =================
  void pilihTanggal(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: tanggal.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) tanggal.value = picked;
  }

  // ================= SUBMIT =================
  void submitForm(BuildContext context) {
    if (selectedPasien.isEmpty ||
        tanggal.value == null ||
        poli.isEmpty ||
        dokter.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Mohon lengkapi semua data!',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (kuota.value <= 0) {
      Get.snackbar(
        'Kuota Habis',
        'Kuota dokter penuh',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    showSuccessDialog(context, selectedPasien.value);
  }
}
