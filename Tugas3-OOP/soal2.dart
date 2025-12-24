import 'dart:io';

class Bank {
  int saldo = 100000;

  void cekSaldo() {
    print("Saldo anda adalah: $saldo");
  }

  void setorTunai() {
    stdout.write("Masukan Jumlah Tabungan: ");
    int setor = int.parse(stdin.readLineSync()!);
    saldo += setor;
    print("Berhasil Menabung. Saldo Sekarang: Rp $saldo");
  }

  void tarikTunai() {
    stdout.write("Masukan Jumlah Penarikan: ");
    int tarik = int.parse(stdin.readLineSync()!);

    if (tarik > saldo) {
      print("Saldo anda tidak cukup !");
    } else {
      saldo -= tarik;
      print("Berhasil Menarik. Saldo Sekarang: Rp $saldo");
    }
  }
}

void main() {
  var bank = Bank();

  print("=== Aplikasi System Bank (OOP) ===");
  print("1. Cek Saldo");
  print("2. Setor Tunai");
  print("3. Tarik Tunai");
  print("4. Keluar");
  stdout.write("Pilih menu: ");
  String pilihan = stdin.readLineSync()!;

  switch (pilihan) {
    case '1':
      bank.cekSaldo();
      break;
    case '2':
      bank.setorTunai();
      break;
    case '3':
      bank.tarikTunai();
      break;
    case '4':
      print("Terima kasih!");
      break;
    default:
      print("Pilihan Tidak Valid");
  }
}
