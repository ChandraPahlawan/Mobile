import 'dart:io';
import 'tanah.dart';
import 'sertifikat.dart';
import 'pengelolaan.dart';

void main() {
  PengelolaanSertifikat app = PengelolaanSertifikat();

  while (true) {
    print("\n=== Pengelolaan & Legalitas Sertifikat Tanah ===");
    print("1. Tambah Sertifikat");
    print("2. Lihat Daftar Sertifikat");
    print("3. Keluar");
    stdout.write("Pilih menu: ");
    String? pilih = stdin.readLineSync();

    if (pilih == "1") {
      stdout.write("Masukkan Nama Pemilik: ");
      String? nama = stdin.readLineSync();

      stdout.write("Masukkan Lokasi Tanah: ");
      String? lokasi = stdin.readLineSync();

      stdout.write("Masukkan Luas Tanah (m²): ");
      double? luas = double.tryParse(stdin.readLineSync() ?? "0");

      stdout.write("Masukkan Nomor Sertifikat (boleh kosong): ");
      String? nomor = stdin.readLineSync();
      nomor = (nomor == "" ? null : nomor);

      if (nama != null && lokasi != null && luas != null) {
        Tanah t = Tanah(lokasi, luas);
        Sertifikat s = Sertifikat(nomor: nomor, namaPemilik: nama, tanah: t);
        app.tambahSertifikat(s);
      } else {
        print("Data tidak valid!");
      }
    } else if (pilih == "2") {
      app.tampilkanSemua();
    } else if (pilih == "3") {
      print("Terima kasih telah menggunakan aplikasi.");
      break;
    } else {
      print("Pilihan tidak valid!");
    }
  }
}
