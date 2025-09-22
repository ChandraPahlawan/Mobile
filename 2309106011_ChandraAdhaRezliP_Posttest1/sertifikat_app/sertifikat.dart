import 'tanah.dart';

class Sertifikat {
  String? nomor; // Bisa null jika belum terdaftar
  String namaPemilik;
  Tanah tanah;

  Sertifikat({this.nomor, required this.namaPemilik, required this.tanah});

  void infoSertifikat() {
    // Null Conditional
    String nomorSertifikat = nomor?.toUpperCase() ?? "BELUM TERDAFTAR";

    print("Sertifikat Tanah:");
    print("Nomor: $nomorSertifikat");
    print("Pemilik: $namaPemilik");
    tanah.infoTanah();
  }

  bool isLegal() {
    // Ternary Operator
    return nomor != null ? true : false;
  }
}
