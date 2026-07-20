import 'item.dart';

class Makanan extends Item {
  String kategori;

  Makanan(String nama, double harga, this.kategori)
      : super(nama, harga);

  @override
  void tampilkanInfo() {
    print(
        'Makanan : $nama | Kategori : $kategori | Harga : Rp${harga.toStringAsFixed(0)}');
  }
}