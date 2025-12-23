import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../models/rekam_medis_model.dart';

class RiwayatController extends GetxController {
  final box = GetStorage();
  final baseUrl = "http://172.16.24.137:8080/api";

  var isLoading = false.obs;
  var riwayat = <RekamMedisItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchRiwayat();
  }

  Future<void> fetchRiwayat() async {
    final token = box.read("token");

    // ⛔ Kalau belum login
    if (token == null) {
      return;
    }

    try {
      isLoading.value = true;

      final request = http.Request(
        'GET',
        Uri.parse("$baseUrl/pasien-diagnosa"),
      );

      // 🔐 TOKEN OTOMATIS (SAMA KAYA FARMASI)
      request.headers.addAll({
        "Authorization": "Key $token",
        "Content-Type": "application/json",
      });

      // 🔥 BODY WAJIB (SESUAI POSTMAN)
      request.body = jsonEncode({
        "nomor": "62895343023218",
        "norm": "10027878",
      });

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final List data = decoded["data"] ?? [];

        riwayat.value =
            data.map((e) => RekamMedisItem.fromJson(e)).toList();
      } else {
        riwayat.clear();
      }
    } catch (_) {
      riwayat.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
