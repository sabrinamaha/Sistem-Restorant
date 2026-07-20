import 'dart:io';

import '../lib/models/makanan.dart';
import '../lib/models/minuman.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

void main() async {
  Manager manager = Manager();

  manager.tambahItem(Makanan('Nasi Goreng', 18000, 'Makanan Berat'));
  manager.tambahItem(Makanan('Ayam Geprek', 20000, 'Makanan Berat'));
  manager.tambahItem(Makanan('Mie Goreng', 16000, 'Makanan Berat'));
  manager.tambahItem(Makanan('Sate Ayam', 25000, 'Makanan Berat'));

  manager.tambahItem(Minuman('Es Teh', 5000, true));
  manager.tambahItem(Minuman('Teh Hangat', 5000, false));
  manager.tambahItem(Minuman('Jus Alpukat', 12000, true));
  manager.tambahItem(Minuman('Kopi Hitam', 8000, false));

  while (true) {
    print('\n============================================================');
    print('                  RESTO NUSANTARA DELIGHT');
    print('============================================================');
    print('1. Lihat Daftar Menu');
    print('2. Tambah Menu');
    print('3. Cari Menu');
    print('4. Kasir');
    print('5. Total Harga Menu');
    print('6. Simpan Data');
    print('7. Keluar');
    print('============================================================');

    stdout.write('Pilih Menu : ');

    try {
      int pilihan = int.parse(stdin.readLineSync()!);

      switch (pilihan) {
        case 1:
          manager.tampilkanSemua();
          break;

        case 2:
          tambahMenu(manager);
          break;

        case 3:
          stdout.write('Masukkan nama menu : ');
          String keyword = stdin.readLineSync()!;
          manager.cariItem(keyword);
          break;

        case 4:
          manager.kasir();
          break;

        case 5:
          print(
              '\nTotal Harga Semua Menu = Rp${manager.hitungTotalMenu().toStringAsFixed(0)}');
          break;

        case 6:
          await manager.simpanData();
          break;

        case 7:
          print('\nProgram selesai.');
          return;

        default:
          print('Menu tidak tersedia.');
      }
    } on FormatException {
      print('Input harus berupa angka.');
    } on DataTidakValidException catch (e) {
      print(e);
    } catch (e) {
      print('Terjadi kesalahan: $e');
    }
  }
}

void tambahMenu(Manager manager) {
  try {
    print('\n================ TAMBAH MENU ================');
    print('1. Makanan');
    print('2. Minuman');

    stdout.write('Pilih : ');
    int jenis = int.parse(stdin.readLineSync()!);

    stdout.write('Nama  : ');
    String nama = stdin.readLineSync()!;

    stdout.write('Harga : ');
    double harga = double.parse(stdin.readLineSync()!);

    if (jenis == 1) {
      stdout.write('Kategori : ');
      String kategori = stdin.readLineSync()!;

      manager.tambahItem(Makanan(nama, harga, kategori));
    } else if (jenis == 2) {
      stdout.write('Dingin? (y/n) : ');
      String jawab = stdin.readLineSync()!;

      bool dingin = jawab.toLowerCase() == 'y';

      manager.tambahItem(Minuman(nama, harga, dingin));
    } else {
      print('Pilihan salah.');
    }
  } on DataTidakValidException catch (e) {
    print(e);
  } on FormatException {
    print('Input angka tidak valid.');
  } catch (e) {
    print(e);
  }
}