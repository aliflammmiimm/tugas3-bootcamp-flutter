class Lingkaran {
  double _ruas = 0;
  double phi = 3.14;

  void setRuas(double value) {
    if (value < 0) {
      _ruas = value * -1;
    } else {
      _ruas = value;
    }
  }

  double getRuas() {
    return _ruas;
  }

  double hitungLuas() {
    return phi * _ruas * _ruas;
  }
}
