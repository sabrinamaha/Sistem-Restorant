import '../exceptions/data_tidak_valid_exception.dart';

abstract class Item {
  String _nama;
  double _harga;

  Item(this._nama, this._harga);

  String get nama => _nama;
  double get harga => _harga;

  set nama(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Nama tidak boleh kosong');
    }
    _nama = value;
  }

  set harga(double value) {
    if (value < 0) {
      throw DataTidakValidException('Harga tidak boleh negatif');
    }
    _harga = value;
  }

  void tampilkanInfo();
}