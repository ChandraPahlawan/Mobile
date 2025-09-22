import 'sertifikat.dart';

class PengelolaanSertifikat {
  List<Sertifikat> daftar = [];

  void tambahSertifikat(Sertifikat s) {
    daftar.add(s);
    print("Sertifikat berhasil ditambahkan!");
  }

  void tampilkanSemua() {
    if (daftar.isEmpty) {
      print("Belum ada sertifikat yang terdaftar.");
    } else {
      print("\n=== Daftar Sertifikat Tanah ===");
      for (var s in daftar) {
        s.infoSertifikat();
        print("Status Legal: ${s.isLegal() ? "LEGAL" : "BELUM LEGAL"}\n");
      }
    }
  }
}
