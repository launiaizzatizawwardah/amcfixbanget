class DokterPendaftaranModel {
  final String nama;
  final String namaPoli;

  final String senin;
  final String selasa;
  final String rabu;
  final String kamis;
  final String jumat;
  final String sabtu;
  final String minggu;

  DokterPendaftaranModel({
    required this.nama,
    required this.namaPoli,
    required this.senin,
    required this.selasa,
    required this.rabu,
    required this.kamis,
    required this.jumat,
    required this.sabtu,
    required this.minggu,
  });

  factory DokterPendaftaranModel.fromJson(Map<String, dynamic> json) {
    return DokterPendaftaranModel(
      nama: json['nama'] ?? '',
      namaPoli: json['nama_poli'] ?? '',
      senin: json['senin'] ?? '-',
      selasa: json['selasa'] ?? '-',
      rabu: json['rabu'] ?? '-',
      kamis: json['kamis'] ?? '-',
      jumat: json['jumat'] ?? '-',
      sabtu: json['sabtu'] ?? '-',
      minggu: json['minggu'] ?? '-',
    );
  }

  /// 🔥 ambil jam pertama yang ADA
  String get jamPraktek {
    final hari = [
      senin,
      selasa,
      rabu,
      kamis,
      jumat,
      sabtu,
      minggu,
    ];
    return hari.firstWhere((h) => h != '-', orElse: () => '-');
  }
}
