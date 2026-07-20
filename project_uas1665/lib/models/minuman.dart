import 'item.dart';

class Minuman extends Item {
  bool dingin;

  Minuman(String nama, double harga, this.dingin)
      : super(nama, harga);

  @override
  void tampilkanInfo() {
    print(
        'Minuman : $nama | ${dingin ? 'Dingin' : 'Panas'} | Harga : Rp${harga.toStringAsFixed(0)}');
  }
}