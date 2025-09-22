class Tanah {
  String lokasi;
  double luas; // dalam m2

  Tanah(this.lokasi, this.luas);

  void infoTanah() {
    print("Lokasi: $lokasi, Luas: ${luas}m²");
  }
}
