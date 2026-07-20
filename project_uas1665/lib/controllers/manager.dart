import 'dart:io';
import '../models/item.dart';

class Manager {
  final List<Item> _items = [];

  void tambahItem(Item item) {
    _items.add(item);
    print('\nMenu berhasil ditambahkan.');
  }

  void tampilkanSemua() {
    if (_items.isEmpty) {
      print('\nBelum ada menu.');
      return;
    }

    print('\n============================================================');
    print('                        DAFTAR MENU');
    print('============================================================');
    print('No  Nama Menu               Harga');
    print('------------------------------------------------------------');

    for (int i = 0; i < _items.length; i++) {
      print(
          '${(i + 1).toString().padRight(3)} ${_items[i].nama.padRight(22)} Rp${_items[i].harga.toStringAsFixed(0)}');
    }

    print('============================================================');
  }

  void cariItem(String keyword) {
    var hasil = _items
        .where((item) =>
            item.nama.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    if (hasil.isEmpty) {
      print('\nMenu tidak ditemukan.');
    } else {
      print('\nHasil Pencarian');
      print('------------------------------------------------------------');
      for (var item in hasil) {
        item.tampilkanInfo();
      }
    }
  }

  double hitungTotalMenu() {
    return _items.fold(0.0, (total, item) => total + item.harga);
  }

  void kasir() {
  if (_items.isEmpty) {
    print("Menu masih kosong.");
    return;
  }

  List<Map<String, dynamic>> keranjang = [];

  // Header
  print("\n======================================================");
  print("                 RESTO SEDAP RASA");
  print("         Jl. Pemuda No. 15, Jepara, Jawa Tengah");
  print("======================================================");
  print("No  Nama Menu                 Harga");
  print("------------------------------------------------------");

  for (int i = 0; i < _items.length; i++) {
    print(
        "${(i + 1).toString().padRight(3)} ${_items[i].nama.padRight(24)} Rp${_items[i].harga.toStringAsFixed(0)}");
  }

  print("------------------------------------------------------");
  print("Masukkan nomor menu 0 jika selesai.");

  while (true) {
    stdout.write("\nNomor Menu : ");
    int pilih = int.parse(stdin.readLineSync()!);

    if (pilih == 0) {
      break;
    }

    if (pilih < 1 || pilih > _items.length) {
      print("Nomor menu tidak tersedia.");
      continue;
    }

    stdout.write("Jumlah Porsi : ");
    int qty = int.parse(stdin.readLineSync()!);

    Item item = _items[pilih - 1];

    keranjang.add({
      "nama": item.nama,
      "harga": item.harga,
      "qty": qty,
      "subtotal": item.harga * qty,
    });

    print("${item.nama} berhasil ditambahkan.");
  }

  if (keranjang.isEmpty) {
    print("Belum ada pesanan.");
    return;
  }

  // Cetak Struk
  print("\n");
  print("==============================================================");
  print("                    RESTO SEDAP RASA");
  print("             Jl. Pemuda No.15, Jepara");
  print("                 Telp. (0291) 123456");
  print("==============================================================");
  print(
      "No  Nama Menu            Qty      Harga       Subtotal");
  print("--------------------------------------------------------------");

  double total = 0;

  for (int i = 0; i < keranjang.length; i++) {
    var data = keranjang[i];

    print(
        "${(i + 1).toString().padRight(4)}"
        "${data["nama"].toString().padRight(20)}"
        "${data["qty"].toString().padRight(9)}"
        "${data["harga"].toStringAsFixed(0).padRight(12)}"
        "${data["subtotal"].toStringAsFixed(0)}");

    total += data["subtotal"];
  }

  print("--------------------------------------------------------------");
  print("TOTAL BELANJA : Rp${total.toStringAsFixed(0)}");
  print("--------------------------------------------------------------");

  double bayar;

  while (true) {
    stdout.write("Bayar        : Rp");
    bayar = double.parse(stdin.readLineSync()!);

    if (bayar >= total) {
      break;
    }

    print("Uang kurang, silakan masukkan lagi.");
  }

  print("Kembalian    : Rp${(bayar - total).toStringAsFixed(0)}");

  print("==============================================================");
  print("        Terima Kasih Telah Berkunjung");
  print("             RESTO SEDAP RASA");
  print("     Jl. Pemuda No.15, Jepara, Jawa Tengah");
  print("==============================================================");
}

  Future<void> simpanData() async {
    print('\nMenyimpan data...');
    await Future.delayed(Duration(seconds: 2));
    print('Data berhasil disimpan.');
  }
}