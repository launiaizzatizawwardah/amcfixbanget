import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '/routes/app_routes.dart';
import 'auth_controller.dart';

class OtpController extends GetxController {
  var isLoading = false.obs;
  var isResending = false.obs;

  final baseUrl = 'http://172.16.24.137:8080/api';
  final box = GetStorage();

  Map<String, String> get headers => {
        "Content-Type": "application/json",
        "Accept": "*/*",
      };

  // ================= KIRIM OTP =================
  Future<void> sendOtp(String nik) async {
    try {
      isLoading.value = true;

      final res = await http.post(
        Uri.parse('$baseUrl/otp'),
        headers: headers,
        body: jsonEncode({"nik": nik.trim()}),
      );

      final data = jsonDecode(res.body);

      if (data["status"] == "success") {
        Get.toNamed(AppRoutes.otpVerification, arguments: {"nik": nik});
      } else {
        Get.snackbar("Gagal", data["message"] ?? "Gagal kirim OTP");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= VERIFY OTP =================
  Future<void> verifyOtp({
    required String nik,
    required String otp,
  }) async {
    try {
      isLoading.value = true;

      final res = await http.post(
        Uri.parse('$baseUrl/verify-otp'),
        headers: headers,
        body: jsonEncode({
          "nik": nik.trim(),
          "otp": otp,
          "uuid": "value",
          "ipaddress": "192.16.23.1",
        }),
      );

      final data = jsonDecode(res.body);

      if (data["status"] == "success") {
        final sessionKey = data["data"]?["sesson_key"];

        if (sessionKey != null) {
          // 🔥 SIMPAN DATA LOGIN (WAJIB)
          box.write("token", sessionKey);
          box.write("nomor", nik);          // fallback sementara
          box.write("norm", "10027878");    // fallback RM

          print("🔐 TOKEN: ${box.read("token")}");
          print("📞 NOMOR: ${box.read("nomor")}");
          print("🧾 NORM : ${box.read("norm")}");

          Get.find<AuthController>().isLoggedIn.value = true;
        }

        Get.offAllNamed(AppRoutes.home1);
      } else {
        Get.snackbar("OTP Salah", data["message"] ?? "OTP tidak valid");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= RESEND OTP =================
  Future<void> resendOtp(String nik) async {
    try {
      isResending.value = true;

      await http.post(
        Uri.parse('$baseUrl/otp'),
        headers: headers,
        body: jsonEncode({"nik": nik.trim()}),
      );

      Get.snackbar("Sukses", "OTP berhasil dikirim ulang");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isResending.value = false;
    }
  }
}
