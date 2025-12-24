class Pegawai {
  String nama;

  Pegawai(this.nama);

  int hitungGaji() {
    return 0;
  }
}

class PegawaiTetap extends Pegawai {
  int gajiPokok;
  int tunjangan;

  PegawaiTetap(String nama, this.gajiPokok, this.tunjangan) : super(nama);

  @override
  int hitungGaji() {
    return gajiPokok + tunjangan;
  }
}

class PegawaiKontrak extends Pegawai {
  int upahHarian;
  int hariMasuk;

  PegawaiKontrak(String nama, this.upahHarian, this.hariMasuk) : super(nama);

  @override
  int hitungGaji() {
    return upahHarian * hariMasuk;
  }
}

void main() {
  var pegawai1 = PegawaiTetap("Ali", 3000000, 500000);
  var pegawai2 = PegawaiKontrak("Indi", 150000, 20);
  var pegawai3 = PegawaiTetap("Rudi", 2000000, 200000);
  var pegawai4 = PegawaiKontrak("Sinta", 100000, 20);

  print("Pegawai Tetap");
  print("Nama : ${pegawai1.nama}");
  print("Gaji : Rp${pegawai1.hitungGaji()}");
  print("");

  print("Pegawai Kontrak");
  print("Nama : ${pegawai2.nama}");
  print("Gaji : Rp${pegawai2.hitungGaji()}");
  print("");

  print("Pegawai Tetap");
  print("Nama : ${pegawai3.nama}");
  print("Gaji : Rp${pegawai3.hitungGaji()}");
  print("");

  print("Pegawai Kontrak");
  print("Nama : ${pegawai4.nama}");
  print("Gaji : Rp${pegawai4.hitungGaji()}");
}
