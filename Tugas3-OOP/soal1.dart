class Segitiga {
  double setengah = 0.5;
  double alas = 20.0;
  double tinggi = 30.0;

  void cariLuas() {
    double luas = setengah * alas * tinggi;
    print(luas);
  }
}

void main() {
  var luasSegitiga = Segitiga();
  luasSegitiga.cariLuas();
}
